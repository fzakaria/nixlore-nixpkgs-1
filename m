From: "sochotnicky" <sochotnicky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop fails to launch
Date: Wed, 12 Jun 2024 13:33:28 +0000
Message-ID: <283144.c2163024469@nixpkgs.nixlore.dev>
In-Reply-To: <283144@nixpkgs.nixlore.dev>
References: <283144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283144#issuecomment-2163024469
X-GitHub-Login: sochotnicky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a possible workaround (which helped me with signal-desktop). Removing some of the cache directories in Signal directory seems to help. In mostly followed https://github.com/signalapp/Signal-Desktop/issues/6735#issuecomment-2067724572 with some tweaks to adjust for different dir names so ended up with:

```sh
rm -rf ~/.config/Signal/Default/GPUCache ~/.config/Signal/GrShaderCache ~/.config/Signal/ShaderCache ~/.config/Signal/Dawn*Cache ~/.config/Signal/ephemeral.json ~/.config/Signal/Code\ Cache
```

Substituting with Element desktop dir might be worth trying as a workaround. 

Edit: `rm -f ~/.config/Signal/ephemeral.json` is enough actually.
