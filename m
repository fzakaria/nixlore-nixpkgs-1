From: "Simon-Laux" <Simon-Laux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deltachat-tauri: init at 2.25.3
Date: Wed, 03 Jun 2026 00:12:30 +0000
Message-ID: <398998.c4607994622@nixpkgs.nixlore.dev>
In-Reply-To: <398998@nixpkgs.nixlore.dev>
References: <398998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398998#issuecomment-4607994622
X-GitHub-Login: Simon-Laux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased it locally and ran into some version missmatches again:
```
      >        Error Found version mismatched Tauri packages. Make sure the NPM package and Rust crate versions are on the same major/minor releases:
       > tauri (v2.8.5) : @tauri-apps/api (v2.5.0)
       > tauri-plugin-log (v2.7.0) : @tauri-apps/plugin-log (v2.4.0)
       > tauri-plugin-opener (v2.5.0) : @tauri-apps/plugin-opener (v2.2.7)
       > tauri-plugin-dialog (v2.4.0) : @tauri-apps/plugin-dialog (v2.2.2)
       > tauri-plugin-clipboard-manager (v2.3.0) : @tauri-apps/plugin-clipboard-manager (v2.2.2)
       > tauri-plugin-store (v2.4.0) : @tauri-apps/plugin-store (v2.2.0)
```
so I made a draft PR to the dc-desktop repo to fix the version mismatch and I built this nix package against that branch (https://github.com/deltachat/deltachat-desktop/pull/6432), looks promising, the menu issue is fixed:
https://github.com/user-attachments/assets/2dd9b8ab-0dff-489b-969e-066c3ab8f48e
