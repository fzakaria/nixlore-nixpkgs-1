From: "batuhan" <batuhan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beeper: should not try to autoupdate
Date: Wed, 23 Apr 2025 22:16:02 +0000
Message-ID: <401086.c2825610629@nixpkgs.nixlore.dev>
In-Reply-To: <401086@nixpkgs.nixlore.dev>
References: <401086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401086#issuecomment-2825610629
X-GitHub-Login: batuhan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```json
{
  "auto_update_disabled": true
}
```

in `config.json` should do the trick. as a reference for where that file needs to be:

```typescipt
export function resolveUserDataDir(): string {
  const profile = process.env.BEEPER_PROFILE || (__DEV__ ? 'dev' : undefined)
  const appName = 'BeeperTexts' + (profile ? `-${profile}` : '')

  if (IS_MAC_OS) return path.join(os.homedir(), 'Library', 'Application Support', appName)
  if (IS_WINDOWS) {
    return process.env.APPDATA
      ? path.join(process.env.APPDATA, appName)
      : path.join(os.homedir(), appName)
  }

  return path.join(
    process.env.XDG_CONFIG_HOME ?? path.join(os.homedir(), '.config'),
    appName,
  )
}
```
