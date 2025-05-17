From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: Google Authenticator 2FA support over XRDP
Date: Sat, 17 May 2025 18:00:38 +0000
Message-ID: <407736.r2848364593@nixpkgs.nixlore.dev>
In-Reply-To: <407736@nixpkgs.nixlore.dev>
References: <407736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407736#pullrequestreview-2848364593
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We should control these flags with options, e.g. `security.pam.services.<name>.googleAuthenticator.forwardPassword`.

If I understand correctly: A user with `googleAuthenticator.enable` would currently be entering the OTP in the first prompt and the password in the second (usually `pam_unix`) prompt. With `forward_pass` enabled, the forwarded password would be empty. Since the `unix` rule has `try_first_pass` set, the empty password check would (presumably) fail, and the user would be prompted for their password as expected. But that could introduce a new delay to verify the empty password.

Other modules like `pam_ldap` and `pam_sss` have `use_first_pass`, not `try_first_pass`, so users of these modules would be forced to switch to providing the OTP and password in the same prompt. Their experience would simply be that their OTP is rejected.

For both of the above reasons, a `forwardPassword` option should default to `false`.

Adding the `nullok` option could enable logins for users that are currently prohibited, so this cannot be silently added as a default. A new option defaulting to `false` would work.
