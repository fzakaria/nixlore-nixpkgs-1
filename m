From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet: add 10.0 preview.1 packages
Date: Tue, 04 Mar 2025 13:11:37 +0000
Message-ID: <385259.c2697529525@nixpkgs.nixlore.dev>
In-Reply-To: <385259@nixpkgs.nixlore.dev>
References: <385259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385259#issuecomment-2697529525
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see:

DllImport:

```
// Metadata version: v4.0.30319
.module extern '/nix/store/y12mnfgyr15fp4zjx4j5yilbaxr1h7bl-libICE-1.1.2/lib/libICE.so.6'
.module extern '/nix/store/zngic6ia4sfd7mjnflcjpv2qa0nlryn3-libSM-1.2.5/lib/libSM.so.6'
```

```
0002d350: 6f2e 3600 2f6e 6978 2f73 746f 7265 2f79  o.6./nix/store/y
0002d360: 3132 6d6e 6667 7972 3135 6670 347a 6a78  12mnfgyr15fp4zjx
0002d370: 346a 3579 696c 6261 7872 3168 3762 6c2d  4j5yilbaxr1h7bl-
0002d380: 6c69 6249 4345 2d31 2e31 2e32 2f6c 6962  libICE-1.1.2/lib
0002d390: 2f6c 6962 4943 452e 736f 2e36 002f 6e69  /libICE.so.6./ni
0002d3a0: 782f 7374 6f72 652f 7a6e 6769 6336 6961  x/store/zngic6ia
```


Regular string used to create a process:

```
    IL_001d:  ldstr      "/usr/bin/codesign"
    IL_0022:  callvirt   instance void [netstandard]System.Diagnostics.ProcessStartInfo::set_FileName(string)
```

```
0001f820: 0000 0004 f401 0000 0464 0000 0022 2f00  .........d..."/.
0001f830: 7500 7300 7200 2f00 6200 6900 6e00 2f00  u.s.r./.b.i.n./.
0001f840: 6300 6f00 6400 6500 7300 6900 6700 6e00  c.o.d.e.s.i.g.n.
```
