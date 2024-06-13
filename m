From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 24.11 rename codeName to Vicuna
Date: Thu, 13 Jun 2024 18:46:21 +0000
Message-ID: <318511.c2166542408@nixpkgs.nixlore.dev>
In-Reply-To: <318511@nixpkgs.nixlore.dev>
References: <318511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318511#issuecomment-2166542408
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it breaks running anything that dynamically reads `/etc/os-release` and reads the `PRETTY_NAME` field in that file if that program doesn't handle non-ascii characters correctly. This will likely be happening for anything that sends that info over the http(which happens with telemetry). 

This includes anything using older versions of Azure.Core, which the original issue was about, and any version of the dotnet cli released over the past year when the runtime changed `RuntimeInfo.OSDescription` to read from the  `PRETTY_NAME`(which was done due to [this issue](https://github.com/dotnet/runtime/issues/83287)) .
That being said, in the case of Azure.Core, you can stop the problem with an environment variable (`AZURE_TELEMETRY_DISABLED`). The dotnet environment variable to disable telemetry does not stop the info from being sent(which it probably should!?), so this bug can't be worked around in that case.
