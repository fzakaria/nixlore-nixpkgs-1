From: "Soup-64" <Soup-64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: speechd: socket activation breaks speechd integration on several packages
Date: Wed, 21 May 2025 17:08:46 +0000
Message-ID: <409485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409485
X-GitHub-Login: Soup-64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

The recent change to move speech-dispatcher to socket activation seems to break programs such as Okular and Vesktop from being able to detect speech-dispatcher despite spd-say working fine. Running `speech-dispatcher --timeout 0` in a terminal then restarting these programs corrects this behavior, leading me to believe it's an issue with socket based activation as opposed to upstream issues with speechd or programs that utilize it.

### Steps to reproduce

1. Install and configure speechd (`services.speechd.enable`)
2. Attempt to use accessibility features seen in programs like Okular or Vesktop's VcNarrator plugin
3. Observe the missing voice selection

### Expected behaviour

programs are capable of interfacing with the speech-dispatcher daemon as usual

### Screenshots

Okular
![Image](https://github.com/user-attachments/assets/4879900a-1717-475b-913d-192a7d847c37)

Vesktop (using the nixpkgs package)
![Image](https://github.com/user-attachments/assets/630d626c-5200-448c-b316-249dfa7b669a)


### Relevant log output

```console
systemctl --user status speech-dispatcher.service
○ speech-dispatcher.service - Common interface to speech synthesizers
     Loaded: loaded (/etc/systemd/user/speech-dispatcher.service; linked-runtime; preset: ignored)
     Active: inactive (dead)
TriggeredBy: ● speech-dispatcher.socket

systemctl --user status speech-dispatcher.socket
● speech-dispatcher.socket - Speech Dispatcher Socket
     Loaded: loaded (/etc/systemd/user/speech-dispatcher.socket; enabled; preset: ignored)
    Drop-In: /nix/store/lvsnhkf6vyxi0haj28v7dv52rpw0iln7-user-units/speech-dispatcher.socket.d
             └─overrides.conf
     Active: active (listening) since Wed 2025-05-21 11:19:51 EDT; 1h 42min ago
 Invocation: f3989886621245de82c05be12f988237
   Triggers: ● speech-dispatcher.service
     Listen: /run/user/1000/speech-dispatcher/speechd.sock (Stream)
     CGroup: /user.slice/user-1000.slice/user@1000.service/app.slice/speech-dispatcher.socket

May 21 11:19:51 nixotonin systemd[1533]: Listening on Speech Dispatcher Socket.
```

### Additional context

This change seems to trace back to the packaging change in speechd 0.12.1 where socket activation was made the default to be in line with upstream recommendations.

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.14.6, NixOS, 25.11 (Xantusia), 25.11pre803506.2795c506fe8f`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.28.3`
- channels(root): `"nixos"`
- nixpkgs: `/nix/store/nvw9cf1nffldxzahsbiv7jgfp832i26b-nixos/nixos`


### Notify maintainers

@berce @jtojnar

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/409485
