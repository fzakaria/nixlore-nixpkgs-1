From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fixing `.override` interface stability
Date: Sat, 20 Sep 2025 17:11:47 +0000
Message-ID: <404946.c3315112120@nixpkgs.nixlore.dev>
In-Reply-To: <404946@nixpkgs.nixlore.dev>
References: <404946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404946#issuecomment-3315112120
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I like Option 3. What do you think about this minor variation on it?
> 
>     * Change the by-name overlay to look for `default.nix` instead of `package.nix`.

This is very close, trading the `attrSet -> nullOr overridableDrv -> any` interface for a `attrSet -> any`, and have that file instead rely on `callPackage` or `import`. Its simpler and just as effective, i'm annoyed that i overcomplicated it.

But the `default.nix` name is problematic IMO. Many migrations to `by-name` fail to update `./default.nix` references in their `updateScript` for example. It's IMO better to have them break loudly, and to have something we can easily grep for.
