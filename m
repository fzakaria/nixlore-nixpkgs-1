From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gupnp-igd:_1.2.0_=E2=86=92_1.6.0;_gupnp-igd:_re?= =?utf-8?q?factor;_libnice:_refactor_and_switch_to_gupnp-igd=5F1=5F6?=
Date: Tue, 01 Apr 2025 17:23:12 +0000
Message-ID: <395063.r2733501578@nixpkgs.nixlore.dev>
In-Reply-To: <395063@nixpkgs.nixlore.dev>
References: <395063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395063#pullrequestreview-2733501578
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Care needs to be taken. `gupnp` pulls in `libsoup_2_4`, while `gupnp_1_6` pulls in `libsoup_3` so this PR “changes allegiance” of `libnice`. If a package transitively depending on `libnice` still somehow pulls in `libsoup_2`, it will likely crash at runtime as symbols from `libsoup_2` will clash with the ones from `libsoup_3`.

- At least `farstream` depends on both `libnice` and `gupnp-igd`.
- Telepathy stuff will almost certainly be broken as well, and there are some dependents in KDE, IIRC. Though Telepathy is basically unmaintained nowadays and can probably be removed.
