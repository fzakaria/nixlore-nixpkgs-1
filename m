From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Specifying `projectFile` as a path rather than string for `buildDotnetModule` causes duplicate assembly attributes error on build
Date: Fri, 05 Apr 2024 12:26:14 +0000
Message-ID: <301735.c2039666315@nixpkgs.nixlore.dev>
In-Reply-To: <301735@nixpkgs.nixlore.dev>
References: <301735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301735#issuecomment-2039666315
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we can realistically make this work.   It's going to try to build `/nix/store/f1dl7hsx0c5hqwfhnps2i9yw2kgr5z8-my-web-api.csproj`, which is no longer in it's source-tree, so it won't be able to find source files, nuget.config, global.json, etc.

`projectFile` really needs to be a relative path to something inside `src`.  Perhaps we could a check for this?
