From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages: prevent incorrect package definitions
Date: Tue, 03 Jun 2025 08:39:56 +0000
Message-ID: <394838.c2934160372@nixpkgs.nixlore.dev>
In-Reply-To: <394838@nixpkgs.nixlore.dev>
References: <394838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394838#issuecomment-2934160372
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is unfortunate that the error message I wrote in the throw is never presented to the user:

> do not use pythonPackages when building Python packages, specify each used package as a separate argument

So, instead of:

```
{
  pythonPackages,
  ...
}:

{
  ...

  dependencies = with pythonPackages; [ pkgA pkgB ];
}
```
write
```
{
  pkgA,
  pkgB,
  ...
}:

{
  ...

  dependencies = [ pkgA pkgB ];
}
```

For a practical example see https://github.com/NixOS/nixpkgs/pull/379092/files
