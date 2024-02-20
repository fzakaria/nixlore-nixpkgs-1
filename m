From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbd: init at 1.37
Date: Tue, 20 Feb 2024 21:47:25 +0000
Message-ID: <290280.rc1496567323@nixpkgs.nixlore.dev>
In-Reply-To: <290280.patch.8cdaf9cd1492@nixpkgs.nixlore.dev>
References: <290280@nixpkgs.nixlore.dev> <290280.patch.8cdaf9cd1492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290280#discussion_r1496567323
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sb/sbd/package.nix b/pkgs/by-name/sb/sbd/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  buildPhase = lib.optionals stdenv.isLinux [ "make -s unix" ] ++ lib.optionals stdenv.isDarwin [ "make -s darwin" ] ++ lib.optionals stdenv.hostPlatform.isWindows [ "make -s win32" ];
> +
> +  meta = with lib; {
> +    description = "Netcat-clone, portable, offers strong encryption - features AES-128-CBC + HMAC-SHA1 encryption, program execution, choosing source port, continuous reconnection with delay and more";
> +    mainProgram = "sbd";
> +    homepage = "https://packetstormsecurity.com/UNIX/netcat/";
> +    license = with licenses; [ gpl1Plus ];

```suggestion
    license = licenses.gpl2Plus;
```
