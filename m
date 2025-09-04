From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpt4all: fails to launch on x86_64-linux
Date: Thu, 04 Sep 2025 07:01:31 +0000
Message-ID: <399842.c3252209296@nixpkgs.nixlore.dev>
In-Reply-To: <399842@nixpkgs.nixlore.dev>
References: <399842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399842#issuecomment-3252209296
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i am able to reproduce this error.

In my case, when  echo $QT_STYLE_OVERRIDE   shows kvantum as output, then gpt4all crashes/core dumps during startup.

The only difference is that my error message shows  "module "kvantum" is not installed"

 echo $QT_STYLE_OVERRIDE 
kvantum

⋉ gpt4all 
[Debug] (Thu Sep 4 08:38:38 2025): SingleApplication: Cannot communicate with primary so assuming primary status.
constructGlobalLlama: could not find Llama implementation for backend: kompute
constructGlobalLlama: could not find Llama implementation for backend: cuda
constructGlobalLlama: could not find Llama implementation for backend: kompute
constructGlobalLlama: could not find Llama implementation for backend: cuda
[Warning] (Thu Sep 4 08:38:39 2025): QQmlApplicationEngine failed to load component
[Warning] (Thu Sep 4 08:38:39 2025): qrc:/gpt4all/main.qml: module "kvantum" is not installed
Segmentation fault         (core dumped) 

My system config:
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.4, NixOS, 25.11 (Xantusia), 25.11.20250902.d0fc308`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.10.1) 2.31.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/ibws0zkigqq72l9269vx70isbcg5r0hp-source`

@Felipe-9: Please first run 

echo $QT_STYLE_OVERRIDE

and check if it shows adwaita-dark which is displayed in your Terminal output.

Then try following workaround solution: Run following one-liner instead:

unset QT_STYLE_OVERRIDE ; gpt4all

gpt4all should launch correctly if QT_STYLE_OVERRIDE is empty....

There seems to be a bug in the gpt4all code to allow this issue to pop up....
