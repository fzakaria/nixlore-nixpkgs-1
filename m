From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Fri, 22 Mar 2024 23:17:45 +0000
Message-ID: <276866.rc1536341199@nixpkgs.nixlore.dev>
In-Reply-To: <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1536341199
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,603 @@
> [...]
> +            "man:bupstash-put(1)"
> +            "https://bupstash.io/doc/man/bupstash-put.html"
> +          ];
> +
> +          path = [ pkgs.openssh ];
> +
> +          after = optional (job.preHook != "") "bupstash-${name}-prehook.service";
> +          before = optional (job.postHook != "" || job.preHook != "") "bupstash-${name}-posthook.service";

```suggestion
          after = optional (job.preHook != "") "bupstash-${name}-prehook.service";
          before = optional (job.postHook != "" || job.preHook != "") "bupstash-${name}-posthook.service";
 
          wants = [
            "bupstash-${name}-prehook.service"
            "bupstash-${name}-posthook.service"
          ];
```

In my tests, which admittedly only targeted a single repository, calling the main service for a repo would not result in hooks being started. Turning around the relationship (wantedBy -> wants) like this does call the hooks in both cases (service called, target called).
