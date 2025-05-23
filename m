From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/filesystems: boot.supportedFilesystems accepts invalid filesystem names
Date: Fri, 23 May 2025 04:55:08 +0000
Message-ID: <410025.c2903261430@nixpkgs.nixlore.dev>
In-Reply-To: <410025@nixpkgs.nixlore.dev>
References: <410025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410025#issuecomment-2903261430
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Proposed solution
`boot.supportedFilesystems` and `boot.initrd.supportedFilesystems` should be a submodule rather than a `types.attrsOf types.bool`. Each possible fs would be an option of type `types.bool`.

pros:
- Trying to access `config.boot.supportedFilesystems.notARealFileSystem` will give the same error as trying to access `config.notAnOption`, which is consistent.
- We can use functionality similar to `mkRenamedOptionModule` to give nice error messages when someone tries to write (for example) `fat32` instead of `vfat`
- The list of supported file systems will be obvious when searching options on search.nixos.org
- Documentation can be added to describe each filesystem
- Existing code that **sets** supportedFilesystems does not need to change; `supportedFilesystems = [ "vfat" ]` and `supportedFilesystems.vfat = false` continue to work *except* for any removed/renamed filesystems

cons:
- Existing code that **reads** supportedFilesystems doesn't *need* to change but should; Currently the code looks like `lib.mkIf (config.boot.supportedFilesystems.jfs or false) ...` and should change to `lib.mkIf config.boot.supportedFilesystems.jfs ...`
- Some things accept multiple names (eg `e2fsprogs` will be installed if any of `ext2`, `ext3`, or `ext4` are enabled) and that would have to be changed to just one name

other notes:
- the `fuse.bindfs` and `fuse.sshfs` filesystems should be renamed, but that's true regardless.
- the values that make sense for `filesystems.<name>.fsType` don't always make sense for `boot.supportedFilesystems`; ex:
  - `auto`, `bind`, `proc` are all okay for `fsType` but not `supportedFilesystems`
