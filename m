From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama-cuda: works with only subset of GPU CUDA architectures supported by ollama, not documented anywhere
Date: Sun, 23 Aug 2026 08:46:18 +0000
Message-ID: <421775.c5385131858@nixpkgs.nixlore.dev>
In-Reply-To: <421775@nixpkgs.nixlore.dev>
References: <421775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421775#issuecomment-5385131858
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all I want to complain a bit about the tone in this issue. Cuda is a complex topic and there is always room to improve, so please be the change you want to see instead of only complaining in this issue. This really kills the mood when you are investing a lot of your free time into NixOS.

Then I can recommend to set [cudaCapabilities](https://nixos.org/manual/nixpkgs/stable/#opt-cudaCapabilities) to get the right caapbility version for your card at the cost of some compute time, but it also saves a lot of storage. My home server shrunk by 8GB when setting this.

Third that is the link to do the doc. Please help to expand it with the things that the people beforehand missed. Writing good doc is hard, especially if you as an expert need to convey everything important that someone new needs and should know.

Then a note on upstream doc: it is upstream doc. Do not take everything for granted and true. You must question yourself: could the compiled support in nixpkgs vary? Ofcourse, we are compiling software ourself and that should be doubled checked.

> NOTE: This is probably a regression because with older nixpkgs it worked for me.

Then 6.1 is not per default on anymore because of https://github.com/NixOS/nixpkgs/blob/5987404c8782ea82c7d3f18656a28c14aab0768c/pkgs/development/cuda-modules/_cuda/db/bootstrap/cuda.nix#L153 , so this works as designed. Not sure if this somewhere in the release notes was written, but if so, then under CUDA with no direct mention of ollama.

Also I can recommend introspecting `pkgs.cudaPackages.flags.cmakeCudaArchitecturesString` in your config with nix repl to see what nixpkgs is compiling in.

> The counterintuitive behavior of nixpkgs limiting GPU architectures is AFAIK not documented anywhere (eg. on [NixOS Wiki article about ollama](https://wiki.nixos.org/wiki/Ollama)). The only way to discover it is through reading the build logs of ollama-cuda

Well, yes and no. Per default Nvidia limits that already. We are currently per default on 12.8 and we go down to capability 5.0 but when the SDK updates to 13.2, we can only go down to 7.5 as nothing lower is supported anymore. see https://en.wikipedia.org/wiki/CUDA#GPUs_supported

This should have a note on the Ollama page, that this depends on the CUDA you have configured. So far it only mentions "most modern" which is not very detailed. Please help you and others out by expanding that section and linking to a good written section in the CUDA article which explains that in more general as this is not limited to ollama.

Next general note: appending cmake flags by hand is not recommendable in this case, the way to override the explicit arguments in the ollama derivation (cudaArches) is preferable.
