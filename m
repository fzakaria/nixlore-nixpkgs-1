From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parseable: init at 1.7.1
Date: Thu, 09 Jan 2025 17:11:36 +0000
Message-ID: <372346.rc1909182647@nixpkgs.nixlore.dev>
In-Reply-To: <372346.patch.3ee5dbcd66bd@nixpkgs.nixlore.dev>
References: <372346@nixpkgs.nixlore.dev> <372346.patch.3ee5dbcd66bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372346#discussion_r1909182647
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parseable/package.nix b/pkgs/by-name/pa/parseable/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  buildFeatures = [ "rdkafka/dynamic-linking" ];
> +
> +  meta = with lib; {
> +    description = "A disk less, cloud native database for logs, observability, security, and compliance.";
> +    homepage = "https://www.parseable.com";
> +    license = licenses.agpl3Only;
> +    maintainers = with maintainers; [ ilyakooo0 ];
> +  };

```suggestion
  meta = {
    description = "Disk less, cloud native database for logs, observability, security, and compliance";
    homepage = "https://www.parseable.com";
    changelog = "https://github.com/parseablehq/parseable/releases/tag/v${version}";
    license = lib.licenses.agpl3Only;
    maintainers = with lib.maintainers; [ ilyakooo0 ];
    mainProgram = "parseable";
  };
```
