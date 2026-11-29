From: "neila-a" <neila-a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [23.11] merkuro-calendar segfaults
Date: Sun, 29 Nov 2026 13:57:37 +0000
Message-ID: <277742.c7256931590@nixpkgs.nixlore.dev>
In-Reply-To: <277742@nixpkgs.nixlore.dev>
References: <277742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277742#issuecomment-7256931590
X-GitHub-Login: neila-a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By enabling `programs.kde-pim.merkuro.enable`, I installed all three Merkuro apps, and all of them encountered segment errors. 
I asked my agent, and he said the core issue is both `messagelib` and `mimetreeparser` export identically named `MimeTreeParser::MessagePart` symbols with different layouts. 
Although I don't fully understand this sentence, the solution it provides is indeed acceptable, at least on my NixOS. 

Its solution is to set the kdePackages.merkuro package via overlay to the following derivation: 
```nix
symlinkJoin { 
  name = "merkuro-fixed"; 
  paths = [ super.merkuro ]; 
  nativeBuildInputs = [ final.makeWrapper ]; 
  postBuild = '' 
    rm -f $out/bin/merkuro-mail
    makeWrapper ${super.merkuro}/bin/merkuro-mail $out/bin/merkuro-mail  
      --set LD_PRELOAD ${super.mimetreeparser}/lib/libKPim6MimeTreeParserCore.so.6
  ''; 
}
```
Even though this solution is far from the language problem you're facing, at least the issue we're running into is the same segmentation fault. Also, I use Simplified Chinese just like what's mentioned in https://bugs.kde.org/show_bug.cgi?id=472793.
By the way, I use the Wayland version of Plasma.
