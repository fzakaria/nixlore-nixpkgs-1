From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cantata: pin to ffmpeg_6; move to by-name; mark darwin as badPlatform
Date: Thu, 07 Nov 2024 00:03:57 +0000
Message-ID: <353982.rc1831875011@nixpkgs.nixlore.dev>
In-Reply-To: <353982.patch.beef1f179faa@nixpkgs.nixlore.dev>
References: <353982@nixpkgs.nixlore.dev> <353982.patch.beef1f179faa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353982#discussion_r1831875011
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cantata/package.nix b/pkgs/by-name/ca/cantata/package.nix
> @@ -0,0 +1,201 @@
> [...]
> +  meta = {
> +    description = "Graphical client for MPD";
> +    mainProgram = "cantata";
> +    homepage = "https://github.com/cdrummond/cantata";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ peterhoeg ];
> +    # Technically, Cantata should run on Darwin/Windows so if someone wants to
> +    # bother figuring that one out, be my guest.

If this is actually a cross platform application, we should mark the platforms correctly and then set the ones it doesn't currently compile/run for as badPlatforms.
