From: "Kemichal" <Kemichal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: add http_config.http_headers
Date: Tue, 23 Sep 2025 19:29:22 +0000
Message-ID: <398311.rc2373262407@nixpkgs.nixlore.dev>
In-Reply-To: <398311.rc2373192245@nixpkgs.nixlore.dev>
References: <398311@nixpkgs.nixlore.dev> <398311.rc2373192245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398311#discussion_r2373262407
X-GitHub-Login: Kemichal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
> @@ -247,6 +247,22 @@ let
>      };
>    };
>  
> +  promTypes.http_header = types.submodule {
> +    options = {
> +      values = mkOpt (types.listOf types.str) ''
> +        Header values.

No, values here is a list of header values.

An example would be:
```
http_headers = {
  "X-Api-Key" = {
    values = [ "1234" ];
  };
  "X-Custom-Header" = {
    values = [ "test" ];
  };
};
```

which would turn into yaml like this:
```
- http_headers:
    X-Api-Key:
      values:
      - '1234'
    X-Custom-Header:
      values:
      - test
```
