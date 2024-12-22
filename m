From: "radek-stasta" <radek-stasta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hyprpaper suddently not working after rebuild switch
Date: Sun, 22 Dec 2024 14:57:55 +0000
Message-ID: <367385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367385
X-GitHub-Login: radek-stasta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I have this configuration of hyprpaper:
```
hyprpaper = {
  enable = true;
  settings = {
    splash = true;
    preload = [ "${config.home.homeDirectory}/.local/share/wallpapers/nord/nord.jpeg" ];
    wallpaper = [
      ",${config.home.homeDirectory}/.local/share/wallpapers/nord/nord.jpeg"
    ];
  };
};
```
With this home manager and nixpkgs in flake.lock, it is working correctly
```
"inputs": {
  "nixpkgs": [
    "nixpkgs"
  ]
},
"locked": {
  "lastModified": 1733484277,
  "narHash": "sha256-i5ay20XsvpW91N4URET/nOc0VQWOAd4c4vbqYtcH8Rc=",
  "owner": "nix-community",
  "repo": "home-manager",
  "rev": "d00c6f6d0ad16d598bf7e2956f52c1d9d5de3c3a",
  "type": "github"
},
"original": {
  "owner": "nix-community",
  "repo": "home-manager",
  "type": "github"
}
},
"nixpkgs": {
"locked": {
  "lastModified": 1733581040,
  "narHash": "sha256-Qn3nPMSopRQJgmvHzVqPcE3I03zJyl8cSbgnnltfFDY=",
  "owner": "nixos",
  "repo": "nixpkgs",
  "rev": "22c3f2cf41a0e70184334a958e6b124fb0ce3e01",
  "type": "github"
},
"original": {
  "owner": "nixos",
  "ref": "nixos-unstable",
  "repo": "nixpkgs",
  "type": "github"
}
},
```
But when I update to:
```
"home-manager": {
  "inputs": {
    "nixpkgs": [
      "nixpkgs"
    ]
  },
  "locked": {
    "lastModified": 1734862405,
    "narHash": "sha256-bXZJvUMJ2A6sIpYcCUAGjYCD5UDzmpmQCdmJSkPhleU=",
    "owner": "nix-community",
    "repo": "home-manager",
    "rev": "cb27edb5221d2f2920a03155f8becc502cf60e35",
    "type": "github"
  },
  "original": {
    "owner": "nix-community",
    "repo": "home-manager",
    "type": "github"
  }
},
"nixpkgs": {
  "locked": {
    "lastModified": 1734649271,
    "narHash": "sha256-4EVBRhOjMDuGtMaofAIqzJbg4Ql7Ai0PSeuVZTHjyKQ=",
    "owner": "nixos",
    "repo": "nixpkgs",
    "rev": "d70bd19e0a38ad4790d3913bf08fcbfc9eeca507",
    "type": "github"
  },
  "original": {
    "owner": "nixos",
    "ref": "nixos-unstable",
    "repo": "nixpkgs",
    "type": "github"
  }
},
```
Hyprland is not working any more. Any info about it? Did something changed? Or is it some bug? I was unable to find any answer online. Thanks

## Steps To Reproduce

Steps to reproduce the behavior:

Update to current version of nixpkgs unstable

## Expected behavior

hyprpaper setting correct wallpaper

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.2-zen1, NixOS, 25.05 (Warbler), 25.05.20241219.d70bd19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/8fwsiv0hd7nw1brkvka0jf1frk3m7qkr-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367385
