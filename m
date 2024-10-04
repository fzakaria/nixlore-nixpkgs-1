From: "MartiniMoe" <MartiniMoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud Memories App logging multiple errors and automatic indexing does not work
Date: Fri, 04 Oct 2024 17:47:31 +0000
Message-ID: <345267.c2394269057@nixpkgs.nixlore.dev>
In-Reply-To: <345267@nixpkgs.nixlore.dev>
References: <345267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345267#issuecomment-2394269057
X-GitHub-Login: MartiniMoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! I now have added the following to my config:

```
services.nextcloud = {
  settings = {
    memories = {
      exiftool_no_local = false;
      exiftool = "${lib.getExe pkgs.exiftool}";
    };
  };
};
```

But the `posix_spawn()` error still appears in the logs :(
