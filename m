From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperlib: init at 3.1.6
Date: Wed, 03 Jul 2024 17:22:23 +0000
Message-ID: <323958.rc1664527928@nixpkgs.nixlore.dev>
In-Reply-To: <323958.patch.d4c29687cbd2@nixpkgs.nixlore.dev>
References: <323958@nixpkgs.nixlore.dev> <323958.patch.d4c29687cbd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323958#discussion_r1664527928
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paperlib/package.nix b/pkgs/by-name/pa/paperlib/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ ByteSudoer ];
> +    platforms = [ "x86_64-darwin" "x86_64-linux" ];
> +    mainProgram = "paperlib";
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +  };
> +in
> +if stdenv.isDarwin then

The two package candidates can be built on all platforms. It would be great if package developers could test their builds on the same machine by exposing all the candidates through the `passthru` attribute. I did that while packaging `caprine-bin` and `losslesscut-bin`.
