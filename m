From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rquickshare: build from source
Date: Tue, 07 Jan 2025 17:41:30 +0000
Message-ID: <368138.c2575881274@nixpkgs.nixlore.dev>
In-Reply-To: <368138@nixpkgs.nixlore.dev>
References: <368138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368138#issuecomment-2575881274
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not see how derivation is messy. I use `app-type-either` only for hashes, tauri & dependencies versions and `meta.mainProgram`.

Splitting the build would mean just a duplication of code and doubling maintenance required (every change that is done for the main version, would be need to be done for the legacy one). In case if mainstream would stop updating their legacy version, we should consider just deprecating it and later removing it. Right now, the philosophy of upstream is to keep them identical to user

I provide the legacy version only because upstream also provides binaries for it in their releases
![image](https://github.com/user-attachments/assets/5131f25b-32db-4df3-babe-e68218c3d5c3)
https://github.com/Martichou/rquickshare/releases/tag/v0.11.2
