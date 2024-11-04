From: "specter42" <specter42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/home-assistant:_I_can't_parse_a_string_in_=E2=80=9Cui?= =?utf-8?q?=5Flovelace.yaml=E2=80=9D_with_an_exclamation_mark_in_it.?=
Date: Mon, 04 Nov 2024 10:56:41 +0000
Message-ID: <352651.c2454402365@nixpkgs.nixlore.dev>
In-Reply-To: <352651@nixpkgs.nixlore.dev>
References: <352651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352651#issuecomment-2454402365
X-GitHub-Login: specter42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I feel a bit stupid, but I'm not sure if I really installed the pr. Currently the fix is not working for me. 
services.home-assistant.lovelaceConfig = {
...
button_card_templates = “!include_dir_merge_named \”custom_components/ui_lovelace_minimalist/lovelace/\“”;
...
};
is still entered in the ui_lovelace.yaml:
button_card_templates: '!include_dir_merge_named “custom_components/ui_lovelace_minimalist/lovelace/”'
I'm pretty new to nixos and the likelihood that the error is on my end I think is pretty high. So, I use flakes and install the pr via overlay.
flake.nix:
home-assistant-pr.url = “github:NixOS/nixpkgs/pull/352746/head”;
overlay:
home-assistant = final: _prev: {
home-assistant-pr = import inputs.home-assistant-pr { inherit (final) system; };
};
nixpkgs = {

overlays = [

...
outputs.overlays.home-assistant
...
];
};

homeassistant.nix:
services.home-assistant = {
...    
    package = pkgs.home-assistant-pr.home-assistant;
...
};
