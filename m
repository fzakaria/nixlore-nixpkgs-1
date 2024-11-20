From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rundeck: init at 5.8.0
Date: Wed, 20 Nov 2024 13:58:21 +0000
Message-ID: <357533.rc1850366661@nixpkgs.nixlore.dev>
In-Reply-To: <357533.r2448701592@nixpkgs.nixlore.dev>
References: <357533@nixpkgs.nixlore.dev> <357533.r2448701592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357533#discussion_r1850366661
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/rundeck/default.nix b/pkgs/servers/rundeck/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    '';
> +    homepage = "https://www.rundeck.com/";
> +    changelog = "https://docs.rundeck.com/docs/history/";
> +    sourceProvenance = with sourceTypes; [ binaryBytecode ];
> +    license = licenses.asl20;
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ liberodark ];
> +  };

```suggestion
  meta = {
    description = "Job scheduler and runbook automation";
    longDescription = ''
      Rundeck is an open source automation service with a web console,
      command line tools and a WebAPI. It lets you easily run automation tasks
      across a set of nodes.
    '';
    homepage = "https://www.rundeck.com/";
    changelog = "https://docs.rundeck.com/docs/history/";
    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
    license = lib.licenses.asl20;
    platforms = lib.platforms.unix;
    maintainers = with lib.maintainers; [ liberodark ];
  };
```
Avoid using the `with` pattern.
