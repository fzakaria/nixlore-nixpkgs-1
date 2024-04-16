From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_rnnoise_2021-01-22_=E2=86=92_0.2?=
Date: Tue, 16 Apr 2024 09:52:49 +0000
Message-ID: <304433.c2058694962@nixpkgs.nixlore.dev>
In-Reply-To: <304433@nixpkgs.nixlore.dev>
References: <304433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304433#issuecomment-2058694962
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're correct. The relevant file is retrieved in the script [download_model.sh](https://github.com/xiph/rnnoise/blob/main/download_model.sh). It fetches a single file from the URL `https://media.xiph.org/rnnoise/models/rnnoise_data-${version}.tar.gz`, where the version is extracted from the file [model_version](https://github.com/xiph/rnnoise/blob/main/model_version), currently set to `0b50c45`. Hence, we can emulate the download script and execute something similar to:

```nix
model_version = "0b50c45";
model = fetchurl {
  url = "https://media.xiph.org/rnnoise/models/rnnoise_data-${model_version}.tar.gz";
  hash = "sha256-SsgcXAiE7EvVkHAmqq4WIJt7ds2df3GvWCCUovmPS0M=";
};

preBuild = ''
  tar xvomf $model
'';
```
