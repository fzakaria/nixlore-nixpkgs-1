From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Chatterino7: init at 7.5.1
Date: Fri, 01 Nov 2024 18:04:49 +0000
Message-ID: <345298.rc1826139321@nixpkgs.nixlore.dev>
In-Reply-To: <345298.patch.27086b1617e7@nixpkgs.nixlore.dev>
References: <345298@nixpkgs.nixlore.dev> <345298.patch.27086b1617e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345298#discussion_r1826139321
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/chatterino2/default.nix b/pkgs/applications/networking/instant-messengers/chatterino2/default.nix
> @@ -1,49 +1,130 @@
> [...]
> +            Chatterino 2 is the second installment of the Twitch chat client series "Chatterino".
> +          ''
> +          + extraDescription;
> +        homepage = "https://github.com/${src.owner}/${src.repo}";
> +        changelog = "https://github.com/${src.owner}/${src.repo}/blob/${src.rev}/CHANGELOG.md";
> +        license = licenses.mit;
> +        platforms = platforms.unix;
> +        maintainers = with maintainers; [

```suggestion
      meta = {
        description = "Chat client for Twitch chat";
        mainProgram = "chatterino";
        longDescription =
          ''
            Chatterino is a chat client for Twitch chat.
            It aims to be an improved/extended version of the Twitch web chat.
            Chatterino 2 is the second installment of the Twitch chat client series "Chatterino".
          ''
          + extraDescription;
        homepage = "https://github.com/${src.owner}/${src.repo}";
        changelog = "https://github.com/${src.owner}/${src.repo}/blob/${src.rev}/CHANGELOG.md";
        license = lib.licenses.mit;
        platforms = lib.platforms.unix;
        maintainers = with lib.maintainers; [
```
