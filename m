From: "M4RC3L05" <M4RC3L05@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitwarden-desktop: work with firefox.nativeMessagingHosts
Date: Thu, 19 Dec 2024 23:39:30 +0000
Message-ID: <347350.c2555960966@nixpkgs.nixlore.dev>
In-Reply-To: <347350@nixpkgs.nixlore.dev>
References: <347350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347350#issuecomment-2555960966
X-GitHub-Login: M4RC3L05
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like @devurandom I to do not have any `com.8bit.bitwarden.json` file.
Currently if i try to enable browser integration form bitwarden i get the following error:

![Screenshot From 2024-12-19 23-34-37](https://github.com/user-attachments/assets/d03086e6-d7c5-42e8-a47d-2bddac658be5)

With the following logs:
```
23:33:51.871 › Error generating manifests: Error: Unable to find binary: /nix/store/hs40jamdw7kxvsmx9xrzb1bymgj29vcq-bitwarden-desktop-2024.12.0/bin/desktop_proxy
23:33:51.872 › Error in browser integration: Error: Unable to find binary: /nix/store/hs40jamdw7kxvsmx9xrzb1bymgj29vcq-bitwarden-desktop-2024.12.0/bin/desktop_proxy
```

And still no file is generated:
```
~ ❱ ls -la ~/.mozilla/native-messaging-hosts/
lrwxrwxrwx - main 19 dez 20:44  .keep -> /nix/store/rnkfx7lhqksij1d2j5lk7dc0w9i2qpa4-home-manager-files/.mozilla/native-messaging-hosts/.keep
```

On my machine i have both firefox and bitwarden being installed using home-manager on a non nixos distro, not sure if that changes something.

Also like i pointed out in the comment above, maybe we need to also include this `desktop_proxy` bin that he tries to reference in the json file.
