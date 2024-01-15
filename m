From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.node-red.withNpmAndGcc does not work as expected, project support
Date: Mon, 15 Jan 2024 10:39:35 +0000
Message-ID: <280767.c1891841608@nixpkgs.nixlore.dev>
In-Reply-To: <280767@nixpkgs.nixlore.dev>
References: <280767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280767#issuecomment-1891841608
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could also make it an argument on the node-red package, that would make the most sense. Then you could have:

```nix
{
  services.node-red.package = (node-red.override { withProjectsFeature = true; });
}
```
