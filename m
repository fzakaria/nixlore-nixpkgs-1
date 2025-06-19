From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: specify temp Nix store for Nix commands
Date: Thu, 19 Jun 2025 14:09:30 +0000
Message-ID: <418153.c2988240049@nixpkgs.nixlore.dev>
In-Reply-To: <418153@nixpkgs.nixlore.dev>
References: <418153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418153#issuecomment-2988240049
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther You're right, I didn't think this through. The resulting JSON points to the temporary directory:
```json
{
  "AMB-plugins.x86_64-linux": {
    "out": "/build/tmp.O0hRSdyCZL/8hz97h4k1d0pqb573v5z9lrym9dj6snj-AMB-plugins-0.8.1"
  },
  "ArchiSteamFarm.x86_64-linux": {
    "out": "/build/tmp.O0hRSdyCZL/q8kf0nbw4n1pfiqily4mr9rwlk197yar-ArchiSteamFarm-6.1.6.7"
  },
  "CuboCore.coreaction.x86_64-linux": {
    "out": "/build/tmp.O0hRSdyCZL/3gkhlgcgqyhpf1z3h8igqy1plq2sks2k-coreaction-5.0.0"
  },
```

And thus it cannot be matched between runs. I'll back off and let https://github.com/NixOS/nixpkgs/pull/406307 (hopefully) to proceed.
