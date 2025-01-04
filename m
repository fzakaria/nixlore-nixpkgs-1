From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jupyter: migrate service to jupyter 7 setup
Date: Sat, 04 Jan 2025 15:21:57 +0000
Message-ID: <367106.r2530757044@nixpkgs.nixlore.dev>
In-Reply-To: <367106@nixpkgs.nixlore.dev>
References: <367106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367106#pullrequestreview-2530757044
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did some [minor nitpicks](https://github.com/NixOS/nixpkgs/compare/9775de7b2f4a9d2894e969690cbb883bbaaf29d7..11ecedb2f7e2fee8b7e375954fff98359c3202c3).

And tested the module like this https://github.com/JohnRTitor/nix-conf/commit/b6c504ab5ad36af2e4e0191fa4ca9fa67e04efa4

Lets me login now (with a previously generated password). But when I tried to generate a new one it showed an error. Could you investigate?

![image](https://github.com/user-attachments/assets/4d7fa84f-906f-4645-b0a7-f0444c80eecf)

I am using a pretty basic config. https://github.com/JohnRTitor/nix-conf/blob/b6c504ab5ad36af2e4e0191fa4ca9fa67e04efa4/dev-environment/jupyter.nix

The above code snippet works if I use the server from
```
nix-shell -p 'python3.withPackages (ps: with ps; [jupyter])' --run 'jupyter notebook'
```
