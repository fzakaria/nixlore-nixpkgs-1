From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] twitch-hls-client: init at 1.3.13
Date: Tue, 17 Dec 2024 16:06:52 +0000
Message-ID: <365656.rc1888803875@nixpkgs.nixlore.dev>
In-Reply-To: <365656.patch.ca27d0ff2802@nixpkgs.nixlore.dev>
References: <365656@nixpkgs.nixlore.dev> <365656.patch.ca27d0ff2802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365656#discussion_r1888803875
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tw/twitch-hls-client/package.nix b/pkgs/by-name/tw/twitch-hls-client/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Minimal CLI client for watching/recording Twitch streams";
> +    homepage = "https://github.com/2bc4/twitch-hls-client.git";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ lenivaya ];
> +    mainProgram = "twitch-hls-client";

try to add 
`sourceProvenance = with lib.sourceTypes; [ fromSource ];`
https://nixos.org/manual/nixpkgs/unstable/#lib.sourceTypes.fromSource

After discussion, add platform annotation
https://nixos.org/manual/nixpkgs/unstable/#var-meta-platforms
