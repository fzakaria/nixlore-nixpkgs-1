From: "huwaireb" <huwaireb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swift-5.8
Date: Fri, 12 Jul 2024 14:47:35 +0000
Message-ID: <320900.c2225753104@nixpkgs.nixlore.dev>
In-Reply-To: <320900@nixpkgs.nixlore.dev>
References: <320900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320900#issuecomment-2225753104
X-GitHub-Login: huwaireb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A fix to the clang linking issues landed on main unknowingly, therefore the initial error is no longer an issue. However, two more errors arose right after. The codesigning one mentioned by @YorikSar, and building it with latest nixpkgs-unstable will error with an unsupported flag being passed.

@reckenrode's ld64 upgrades (https://github.com/NixOS/nixpkgs/pull/307880) fixes the codesigning errors, and he also suggested passing `hardeningDisable = [ "zerocallusedregs" ];` to the swift derivation which outright fixes it.

Once #307880 lands on master (soon), passing `hardeningDisable = [ "zerocallusedregs" ];` to the derivation and unmarking it as broken, will solve this issue.
