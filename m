From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/duckdns: init module
Date: Sat, 09 Nov 2024 11:55:56 +0000
Message-ID: <294489.rc1835347638@nixpkgs.nixlore.dev>
In-Reply-To: <294489.patch.9563f469c17e@nixpkgs.nixlore.dev>
References: <294489@nixpkgs.nixlore.dev> <294489.patch.9563f469c17e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294489#discussion_r1835347638
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/duckdns.nix b/nixos/modules/services/misc/duckdns.nix
> @@ -0,0 +1,124 @@
> [...]
> +        else
> +            echo "Your IP was updated at $(date) to IPv4: $IPV4 & IPv6 to: $IPV6"
> +        fi
> +    elif [[ "$RESPONSE" = "OK" ]] && [[ "$IPCHANGE" = "NOCHANGE" ]]; then
> +        echo "DuckDNS request at $(date) successful. IP(s) unchanged."
> +    else
> +        echo -e "Something went wrong, please check your settings\nThe response returned was:\n$DRESPONSE\n"
> +    fi

I think we should return a non-zero exit code to make monitoring failures easier.
```suggestion
    else
        echo -e "Something went wrong, please check your settings\nThe response returned was:\n$DRESPONSE\n"
        exit 1
    fi
```
