From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resources: init at 1.2.1
Date: Mon, 27 Nov 2023 09:21:01 +0000
Message-ID: <270250.rc1405862652@nixpkgs.nixlore.dev>
In-Reply-To: <270250.r1749977556@nixpkgs.nixlore.dev>
References: <270250@nixpkgs.nixlore.dev> <270250.r1749977556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270250#discussion_r1405862652
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/resources/default.nix b/pkgs/applications/system/resources/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Resources shows CPU, GPU, Network and Memory utilization graphs and currently active processes.";
> +    homepage = "https://github.com/nokyan/resources";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ lukas-heiligenbrunner ];
> +    platforms = lib.platforms.all;

Added a few more attributes, removed punctuation from description, and changed `platforms`. Correct me if I'm wrong, but this seems like it's meant for linux only, considering the dependency on systemd stated in the README.

```suggestion
    description = "Resources shows CPU, GPU, Network and Memory utilization graphs and currently active processes";
    homepage = "https://github.com/nokyan/resources";
    changelog = "https://github.com/nokyan/resources/releases/tag/${version}";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ lukas-heiligenbrunner ];
    platforms = lib.platforms.linux;
    mainProgram = "resources";
```
