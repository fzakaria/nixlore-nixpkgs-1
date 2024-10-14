From: "Vcele" <Vcele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: box64: Missing libgcc_s.so.1 when running a x86_64 executable
Date: Mon, 14 Oct 2024 14:19:36 +0000
Message-ID: <345301.c2411408640@nixpkgs.nixlore.dev>
In-Reply-To: <345301@nixpkgs.nixlore.dev>
References: <345301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345301#issuecomment-2411408640
X-GitHub-Login: Vcele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also used the binary from the nix-store. I managed to fix the issue by setting "LD_LIBRARY_PATH" to:

```
    systemd.services.terraria = {
      serviceConfig = {
        Environment = "LD_LIBRARY_PATH=${pkgsCross.libgcc}/lib";
      };
    };
```
