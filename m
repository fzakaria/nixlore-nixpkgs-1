From: "adam248" <adam248@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muse-sounds-manager: init at 1.1.0.587
Date: Mon, 16 Sep 2024 01:20:02 +0000
Message-ID: <341856.rc1760435386@nixpkgs.nixlore.dev>
In-Reply-To: <341856.patch.026662eb8e2f@nixpkgs.nixlore.dev>
References: <341856@nixpkgs.nixlore.dev> <341856.patch.026662eb8e2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341856#discussion_r1760435386
X-GitHub-Login: adam248
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/muse-sounds-manager/package.nix b/pkgs/by-name/mu/muse-sounds-manager/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    mv usr/* opt $out/
> +    substituteInPlace $out/bin/muse-sounds-manager --replace-fail /opt/ $out/opt/
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Manage MuseScore Libraries";

a small thing but i think it is worth a change.
maybe the description could be a bit clearer as:
"Manage Muse Hub Sounds libraries for MuseScore" as "MuseScore Libraries" can mean a library of music scores and not instument sounds.  
Also someone might search for the package by typing MuseScore Sounds or Muse Hub instead of Muse Sounds Manager.
This is because Muse has Muse Hub for the Win/Mac versions.
