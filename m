From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PAM Password quality] change password allowed using wrong credentials
Date: Thu, 04 Jul 2024 17:51:38 +0000
Message-ID: <287420.c2209405124@nixpkgs.nixlore.dev>
In-Reply-To: <287420@nixpkgs.nixlore.dev>
References: <287420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287420#issuecomment-2209405124
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my testing, I see `passwd: password updated successfully`, but the user's password does not actually change if the current password given is incorrect. So, I don't think there is an actual security problem here.

The man pages for `pam_pwquality` and `pam_unix` both recommend setting `use_authtok` for `pam_unix`. They also show in examples, but do not explicitly discuss, using the `required` control for `pam_unix`. Password checking works correctly using this config in addition to the config posted above:

```
security.pam.services.passwd.rules.password.unix = {
  control = lib.mkForce "required";
  settings.use_authtok = true;
};
```

> Is this an actual error in the module that needs to be investigated, or have we just made a mistake in the configuration from above?

I wouldn't say it's an error in the module, but it's certainly a rough edge. I'm not sure why NixOS uses `sufficient` for `pam_unix` in a few places.

A good way to make this easier for users would be to add a NixOS module (i.e. `security.pam.pwquality`) that sets up both rules.
