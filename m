From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: improve EOL evaluation errors
Date: Mon, 09 Dec 2024 23:39:43 +0000
Message-ID: <363439.c2529792264@nixpkgs.nixlore.dev>
In-Reply-To: <363439@nixpkgs.nixlore.dev>
References: <363439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363439#issuecomment-2529792264
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, it doesn't, but it gets used as reference for new things constantly and provides a certain measure of standardization as if you've seen one wrapper you have an idea of how other wrappers will work. If this wasn't an issue for other compilers which are used much more widely than .NET I don't see why this should be an issue for us or something addressed at a higher level across all of nixpkgs.
> 
> Users are putting themselves **and others** at risk by using .NET 6 and/or 7. I don't think this should be easy nor painless to do. It should cause as big of an annoyance as possible so they actually think about what they're doing and maintainers actually do something about it.

Lets discuss this here because it's not related to the line of code quoted.

This is about whether we do anything at all.  i.e. Do we even remove `knownVulnerabilities` from the wrapper?

Right now you have to do this:

```
    nixpkgs.config.permittedInsecurePackages = [
      "dotnet-sdk-6.0.428"
      "dotnet-sdk-wrapped-6.0.428"
    ];
```

IMO there's no benefit in requiring that the wrapper be permitted separately.  It's just confusing.
