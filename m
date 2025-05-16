From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security: init lsm option
Date: Fri, 16 May 2025 21:58:42 +0000
Message-ID: <395855.c2887744326@nixpkgs.nixlore.dev>
In-Reply-To: <395855@nixpkgs.nixlore.dev>
References: <395855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395855#issuecomment-2887744326
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This changed the apparmor module, why were apparmor maintainers not notified of this change?

Also: This implementation is problematic. Enabling the `apparmor` module now sets the lsm list to `[ "apparmor" ]`. The problem: If unspecified on kernel command line, the kernel will use whatever LSMs it was compiled with by default. Specifically, adding `lsm=apparmor` disables all other LSM, including things for which we don't have explicit nixos modules, like `landlock`. While it might not have fully broken apparmor, this arguably makes apparmor users be *less secure* than without apparmor now. This is unacceptable.

Reported in https://matrix.to/#/!ATURSDtpSAgOTfvtbq:lossy.network/$TSRDDACk-Tf6E0Br9jUzEzJSVQ-SN8LO8QFfOQrYd0E?via=nixos.org&via=matrix.org&via=stratum0.org

> I noticed the apparmor module sets security.lsm = ["apparmor"] to enable apparmor.
> But this disables all other LSMs. Is this generally known? I was surprised.
> This also affects hardened profile users, because hardened profile enables apparmor.
> 
> apparmor disabled: capability,landlock,yama,selinux,bpf
> apparmor enabled: capability,apparmor
