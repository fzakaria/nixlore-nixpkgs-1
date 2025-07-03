From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Midisnoop
Date: Thu, 03 Jul 2025 06:51:11 +0000
Message-ID: <421914.rc2181997601@nixpkgs.nixlore.dev>
In-Reply-To: <421914.patch.eebcaa95be02@nixpkgs.nixlore.dev>
References: <421914@nixpkgs.nixlore.dev> <421914.patch.eebcaa95be02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421914#discussion_r2181997601
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/midisnoop/default.nix b/pkgs/applications/audio/midisnoop/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  '';
> +
> +  meta = with pkgs.lib; {
> +    description = "A simple MIDI monitor and prober";
> +    homepage = "https://github.com/surfacepatterns/midisnoop"; # Corrected homepage to the GitHub repository
> +    license = licenses.gpl2Only;
> +    platforms = platforms.linux;
> +  };

```suggestion
  meta = {
    description = "A simple MIDI monitor and prober";
    homepage = "https://github.com/surfacepatterns/midisnoop";
    license = lib.licenses.gpl2Only;
    platforms = lib.platforms.linux;
  };
```
1. `with lib;` is an antipattern which is getting cleaned up in Nixpkgs, avoid it. 
2. MUST set a maintainer, yourself (preferably) and/or a consenting person
