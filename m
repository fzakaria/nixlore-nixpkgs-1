From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: simple-scan: FileChooser dialog causes crash when saving
Date: Mon, 04 Dec 2023 22:01:31 +0000
Message-ID: <271991.c1839557133@nixpkgs.nixlore.dev>
In-Reply-To: <271991@nixpkgs.nixlore.dev>
References: <271991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271991#issuecomment-1839557133
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting.

If you run simple-scan in console, do you see anything logged?

Could you get the result of `bt` in `coredumpctl gdb` after the crash?

Preferably with GTK debug symbols (add `gtk4` to `environment.systemPackages` and `environment.enableDebugInfo = true;`. You might need to re-log in (or run the `coredumpctl` command with `NIX_DEBUG_INFO_DIRS=/run/current-system/sw/lib/debug` in the environment) if you have not enabled it before.
