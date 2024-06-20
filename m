From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.4.1 -> 0.5.2
Date: Thu, 20 Jun 2024 17:34:34 +0000
Message-ID: <318647.c2181202806@nixpkgs.nixlore.dev>
In-Reply-To: <318647@nixpkgs.nixlore.dev>
References: <318647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318647#issuecomment-2181202806
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks, that's brilliant! Sounds like `src/NexusMods.App/NexusMods.App.csproj` made the difference then, could you explain why that works better than using the sln?

buildDotnetModule is mostly made to work with `.csproj` files from my experience, I tried removing the flags to see if they were the issue but once I realized it still wasn't working, I though that the issue was the `ErrorOnDuplicatePublishOutputFiles` that was being set in `preConfigure` as it looked more like it was hiding an error rather than actually fixing something, and in this case it was, given that multiple projects had the Dependency Injection package, it was probably just skipping it.
