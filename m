From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud Memories App logging multiple errors and automatic indexing does not work
Date: Sun, 08 Dec 2024 18:32:43 +0000
Message-ID: <345267.c2526312531@nixpkgs.nixlore.dev>
In-Reply-To: <345267@nixpkgs.nixlore.dev>
References: <345267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345267#issuecomment-2526312531
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix seems to work on my side, using the following:
```nix
  services.nextcloud.settings = {
      "memories.exiftool_no_local" = false;
      "memories.exiftool" = "${lib.getExe pkgs.exiftool}";
    };
  };
```
