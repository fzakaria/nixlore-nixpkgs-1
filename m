From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/loki: Implement configuration verification
Date: Sat, 18 May 2024 18:16:44 +0000
Message-ID: <311999.c2118907456@nixpkgs.nixlore.dev>
In-Reply-To: <311999@nixpkgs.nixlore.dev>
References: <311999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311999#issuecomment-2118907456
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we make this optional? If you use `-config.expand-env=true` to expand environment variables in your config, the validation may end up failing even though it will be fine at runtime:

```
failed parsing config: /nix/store/85dzsqn3qjhzqfjmaiz95xgr4x9jag4c-loki-config.json: parse "http://${AWS_ACCESS_KEY_ID}:${AWS_SECRET_ACCESS_KEY}@garage.service.consul:3902": net/url: invalid userinfo. Use `-config.expand-env=true` flag if you want to expand environment variables in your config file
```
