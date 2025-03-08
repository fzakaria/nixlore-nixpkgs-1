From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] electron-{bin,source,chromedriver}_35: init at 35.0.3
Date: Sat, 08 Mar 2025 16:37:51 +0000
Message-ID: <387294.c2708385263@nixpkgs.nixlore.dev>
In-Reply-To: <387294@nixpkgs.nixlore.dev>
References: <387294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387294#issuecomment-2708385263
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the culprit:
https://github.com/electron/electron/blob/e4bd0cd3dcc57cb6889f845c75952bf999cbf581/script/node/generate_node_headers.py#L34-L39

The directory is not called "Testing" in release builds. They expect the ELECTRON_OUT_DIR do be set to "Release".
