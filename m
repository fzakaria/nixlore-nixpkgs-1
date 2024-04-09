From: "flexiondotorg" <flexiondotorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: add cjson to obs-studio so RIST support is enabled
Date: Tue, 09 Apr 2024 17:26:10 +0000
Message-ID: <302830.c2045739159@nixpkgs.nixlore.dev>
In-Reply-To: <302830@nixpkgs.nixlore.dev>
References: <302830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302830#issuecomment-2045739159
X-GitHub-Login: flexiondotorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While building OBS Studio, the following is logged: 

```
obs-studio> Package libcjson was not found in the pkg-config search path.
obs-studio> Perhaps you should add the directory containing `libcjson.pc'
obs-studio> to the PKG_CONFIG_PATH environment variable
obs-studio> Package 'libcjson', required by 'librist', not found
obs-studio> Package libcjson was not found in the pkg-config search path.
obs-studio> Perhaps you should add the directory containing `libcjson.pc'
obs-studio> to the PKG_CONFIG_PATH environment variable
obs-studio> Package 'libcjson', required by 'librist', not found
obs-studio> Package libcjson was not found in the pkg-config search path.
obs-studio> Perhaps you should add the directory containing `libcjson.pc'
obs-studio> to the PKG_CONFIG_PATH environment variable
obs-studio> Package 'libcjson', required by 'librist', not found
obs-studio> Package libcjson was not found in the pkg-config search path.
obs-studio> Perhaps you should add the directory containing `libcjson.pc'
obs-studio> to the PKG_CONFIG_PATH environment variable
obs-studio> Package 'libcjson', required by 'librist', not found
```

I assumed that cjson's absence was degrading the feature support in OBS Studio. Perhaps not; it could just be noise, but adding `cjson` silences those log messages.
