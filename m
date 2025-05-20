From: "alyraffauf" <alyraffauf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prowlarr: add configurable dataDir and user/group options
Date: Tue, 20 May 2025 11:39:21 +0000
Message-ID: <408902.c2894023245@nixpkgs.nixlore.dev>
In-Reply-To: <408902@nixpkgs.nixlore.dev>
References: <408902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408902#issuecomment-2894023245
X-GitHub-Login: alyraffauf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
      tmpfiles.settings."10-prowlarr".${cfg.dataDir}.d = {
        inherit (cfg) user group;
        mode = "0700";
      };
```

This is what I included, based on lidarr's module (and others). I believe it _should_ change permissions of the directory to the prowlarr user, as needed, but I have not yet tested this. I'll spin something up now.
