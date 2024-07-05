From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/elasticsearch: refactoring
Date: Fri, 05 Jul 2024 01:20:14 +0000
Message-ID: <324692.rc1666140402@nixpkgs.nixlore.dev>
In-Reply-To: <324692.patch.2ce012f2b963@nixpkgs.nixlore.dev>
References: <324692@nixpkgs.nixlore.dev> <324692.patch.2ce012f2b963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324692#discussion_r1666140402
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/elasticsearch.nix b/nixos/modules/services/search/elasticsearch.nix
> @@ -149,6 +157,18 @@ in
>        default = true;
>      };
>  
> +    user = mkOption {
> +      type = types.str;
> +      default = "elasticsearch";
> +      description = "User account under which Elasticsearch runs.";

```suggestion
      description = ''
        User account under which Elasticsearch runs.

        If left as the default value this user will automatically be created on system activation, otherwise you are responsible for ensuring the user exists before the Elasticsearch service starts.
      '';
```

what about this? and something like that for `group` too?
