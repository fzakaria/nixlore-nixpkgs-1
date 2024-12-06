From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove uneccessary uses of dotnetCorePackages.combinePackages
Date: Fri, 06 Dec 2024 20:18:19 +0000
Message-ID: <362431.c2524084255@nixpkgs.nixlore.dev>
In-Reply-To: <362431@nixpkgs.nixlore.dev>
References: <362431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362431#issuecomment-2524084255
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If possible I'd prefer to combine this with the marking of the nuget packages as insecure, because preferably they should be insecure as well.

@emilazy I'm curious what you think of this, since it's related to marking the SDKs EOL.   There's no real reason the nuget packages shouldn't also be marked with the same vulnerability, but:

- the fallout is going to be a bit wider
- it's going to be very cumbersome to bypass with `permittedInsecurePackages` because you'll have to mark at least all of these:

```
nix-repl> dotnet-sdk_6.packages
[
«derivation /nix/store/qwxdl9w0580l3156fw9zd2sz1fnii8cx-Microsoft.AspNetCore.App.Ref-6.0.36.drv»
  «derivation /nix/store/i7kkajh2xgf1qi8csyqmy2cgy2x9xn03-Microsoft.NETCore.DotNetAppHost-6.0.36.drv»
  «derivation /nix/store/xxvg4ffdljznshnfn0189k6chma5mmnc-Microsoft.NETCore.App.Ref-6.0.36.drv»
  «derivation /nix/store/x2rbd6f59jk9z0j20y70wczl07djxk06-Microsoft.NETCore.DotNetHost-6.0.36.drv»
  «derivation /nix/store/j6xa0arinszpq85kzpw45f928631aw7v-Microsoft.NETCore.DotNetHostPolicy-6.0.36.drv»
  «derivation /nix/store/j55n06as7d1dwb807vzazgm2xv15jdsk-Microsoft.NETCore.DotNetHostResolver-6.0.36.drv»
  «derivation /nix/store/j418qpahx576a79sgm5407rk4nkka9cp-Microsoft.NETCore.App.Crossgen2.linux-x64-6.0.36.drv»
  «derivation /nix/store/xwjnrdmzby68rxwkd2v7fayn3r9z85r7-Microsoft.AspNetCore.App.Runtime.linux-x64-6.0.36.drv»
  «derivation /nix/store/5rczynq3hqp2ih2nvg9krafmgim27820-Microsoft.NETCore.App.Host.linux-x64-6.0.36.drv»
  «derivation /nix/store/mdxs015110cpfza6s9f3a5jxlqjaam09-Microsoft.NETCore.App.Runtime.linux-x64-6.0.36.drv»
  «derivation /nix/store/2xpkcib92grbwwhcagh18jpn0s98w4nw-runtime.linux-x64.Microsoft.NETCore.DotNetAppHost-6.0.36.drv»
  «derivation /nix/store/vhhbijd0kbb45n87drnhsbqwj7qm97mv-runtime.linux-x64.Microsoft.NETCore.DotNetHost-6.0.36.drv»
  «derivation /nix/store/3iqd4nka2h67bglhs3gmvf8a4bmaf9d1-runtime.linux-x64.Microsoft.NETCore.DotNetHostPolicy-6.0.36.drv»
  «derivation /nix/store/90ny81c75zxaj8arjcs7pqyhqp85p4n2-runtime.linux-x64.Microsoft.NETCore.DotNetHostResolver-6.0.36.drv»
  «derivation /nix/store/9gy44a95z0r6cvqiawq0sv7mpxvdi0p5-Microsoft.NETCore.App.Runtime.Mono.linux-x64-6.0.36.drv»
]
```

Also, if we do this, surely the right thing to do would be to backport it to 24.11.

Edit: thinking out loud, maybe we could look into periodically pulling vulnerabilities from nuget and applying them via fetchNupkg overrides.
