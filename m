From: "zspher" <zspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_sqruff_0.20.2_=E2=86=92_0.25.9?=
Date: Sat, 01 Mar 2025 18:49:21 +0000
Message-ID: <385088.c2692363815@nixpkgs.nixlore.dev>
In-Reply-To: <385088@nixpkgs.nixlore.dev>
References: <385088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385088#issuecomment-2692363815
X-GitHub-Login: zspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi, i've gotten it working with
```nix
  postPatch = ''
    substituteInPlace \
    crates/cli/tests/fix_parse_errors.rs \
    crates/cli/tests/config_not_found.rs \
    crates/cli/tests/fix_return_code.rs \
    crates/cli/tests/configure_rule.rs \
    crates/cli/tests/ui_github.rs \
    crates/cli/tests/ui_json.rs \
    crates/cli/tests/ui.rs \
    --replace-fail \
      'sqruff_path.push(format!("../../target/{}/sqruff", profile));' \
      'sqruff_path.push(format!("../../target/${stdenv.hostPlatform.rust.cargoShortTarget}/{}/sqruff", profile));'
  '';

```
had to disable the `ui_with_dbt` test; still haven't found a way to patch that.
