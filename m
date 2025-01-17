From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zed-editor: Build remote server
Date: Fri, 17 Jan 2025 13:42:56 +0000
Message-ID: <366966.c2598396451@nixpkgs.nixlore.dev>
In-Reply-To: <366966@nixpkgs.nixlore.dev>
References: <366966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366966#issuecomment-2598396451
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copying over the usage explanation from #370017:

I've updated the binary name in the `remote_server` output to match what Zed expects on the remote, meaning you can symlink `"${pkgs.zed-editor.remote_server}/bin"` to `~/.zed_server` on the remote host to make use of it. I think at the moment it is fair to expect the end user to ensure the remote uses the same version of the zed-editor package as the local client.

In home-manager, this can be used as follows:
```nix
{ pkgs, ... }:
{
  home.file.".zed_server".source = "${pkgs.zed-editor.remote_server}/bin";
}
```
If the version does not match, Zed will try to upload the binary itself (as the existing remote binary has a version-specific name), and in this particular example fail to do so because I symlinked `.zed_server` to a read-only directory in the Nix store:

https://github.com/user-attachments/assets/6ffacb2b-b901-4920-81af-1f4a88e71489

Alternatively, users may choose to only symlink the binary and not the directory, so Zed will successfully fall back to its own binary upload if the remote package version does not match:
```nix
{ pkgs, ... }:
let
  inherit (pkgs.zed-editor) version remote_server;
  binary_name = "zed-remote-server-stable-${version}";
in
{
  home.file.".zed_server/${binary_name}".source = "${remote_server}/bin/${binary_name}";
}
```
