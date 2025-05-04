From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meowpdf: init at 1.0.0
Date: Sun, 04 May 2025 22:59:34 +0000
Message-ID: <404117.c2849484649@nixpkgs.nixlore.dev>
In-Reply-To: <404117@nixpkgs.nixlore.dev>
References: <404117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404117#issuecomment-2849484649
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 To get macos working I think there needs to be changes to the repo itself. Replacing the notify package in the Cargo.toml with

```
[target.'cfg(target_os = "macos")'.dependencies]
notify = { version = "6.1.1", default-features = false, features = ["crossbeam-channel", "macos_fsevent"] }

[target.'cfg(not(target_os = "macos"))'.dependencies]
notify = { version = "6.1.1", default-features = false, features = ["crossbeam-channel"] }
```

gets me a bit further along but still fails when linking
