From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch `umockdev` to `strictDeps = true;`
Date: Tue, 23 Jan 2024 14:46:36 +0000
Message-ID: <280697.c1906206490@nixpkgs.nixlore.dev>
In-Reply-To: <280697@nixpkgs.nixlore.dev>
References: <280697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280697#issuecomment-1906206490
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`umockdev-record` and the test for `umockdev-run` both use `udevadm` to get information about devices, which is not currently provided by any input. Adding `systemdMinimal` (which provides `udevadm`) to the check inputs makes this build without errors, even with `strictDeps`. Since `umockdev-record` (a binary output) needs `udevadm`, `systemdMinimal` should probably also be in the regular build inputs.

(just stumbled across this randomly and thought I'd try to find out what's up)
