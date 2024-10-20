From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ani-skip: init at 1.0.1
Date: Sun, 20 Oct 2024 18:56:04 +0000
Message-ID: <339027.rc1807922536@nixpkgs.nixlore.dev>
In-Reply-To: <339027.rc1741928263@nixpkgs.nixlore.dev>
References: <339027@nixpkgs.nixlore.dev> <339027.rc1741928263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339027#discussion_r1807922536
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ani-skip/package.nix b/pkgs/by-name/an/ani-skip/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  '';
> +
> +  postFixup = ''
> +    substituteInPlace $out/bin/ani-skip \
> +      --replace-fail '--script-opts=%s' "--script=$out/share/mpv/scripts/skip.lua --script-opts=%s"
> +
> +    wrapProgram $out/bin/ani-skip \
> +      --suffix PATH : ${lib.makeBinPath finalAttrs.runtimeInputs}

I also think the current approach is fine. @SuperSandro2000 Do you have any objections to merging this as is?
