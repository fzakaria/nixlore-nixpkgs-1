From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darling: drop
Date: Mon, 23 Jun 2025 11:21:13 +0000
Message-ID: <405727.c2996030375@nixpkgs.nixlore.dev>
In-Reply-To: <405727@nixpkgs.nixlore.dev>
References: <405727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405727#issuecomment-2996030375
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Thesola10 I had discussed the matter with @zhaofengli and @emilazy in the Nixpkgs Python Matrix room a while ago. My understanding is that it is nixpkgs' goal to ultimately remove all sources of Python2 in nixpkgs.

Quoting @zhaofengli's message from that channel:
> I believe so [Darling is shipping its own version of CPython2], and it's used when you run xcode-select --install inside the container. At build time, nixpkgs-provided host Python 2 can be used to compile the bytecode if compilePy2Bytecode is true, and at runtime, darling-provided macOS Python 2 is used to execute it (regardless of the value of compilePy2Bytecode).

Seeing as he is the one who made [Python2 optional for the build](https://blog.darlinghq.org/2023/08/21/progress-report-q2-2023#2023) I am inclined to believe him 😄 It also aligns with the fact that Macs don't ship Python2 nowadays, so there has to be something to run the compiled Python2 bytecode on the system.

Additionally, the `darling` packages states `platforms = [ "x86_64-linux" ];`, which means that only `x86_64-darwin` binaries can be emulated, if I understand this correctly @zhaofengli? 
Apple is [dropping x86_64-darwin support for new Macs starting next year](https://en.m.wikipedia.org/wiki/Mac_transition_to_Apple_silicon#2025), and [nixpkgs is following suit](https://github.com/NixOS/nixpkgs/pull/415566), so unless `darling` cuts a new release, I'm not sure if we're interested in readding the package.

Is pinning to a specific commit prior to the drop of `darling` not an option? I feel like this could be solved by overlaying instead of readding a package that will likely find its end sooner rather than later.
