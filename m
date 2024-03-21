From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pretix, nixos/pretix: Not generating all languages
Date: Thu, 21 Mar 2024 12:45:41 +0000
Message-ID: <297708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297708
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The pretix package does not contain generated locales for `de-informal`, causing internal server errors when trying to select this language (concretely when clients try to access `jsi18n/de-informal/djangojs.js`).

### Steps To Reproduce

Steps to reproduce the behavior:

1. Enable the pretix module with `services.pretix.settings.languages.enabled = "en,de,de-informal"`
2. Create an organizer and select german-informal in the localisation settings.
3. Open the organiser profile, be greeted by an "Internal Server Error" page.

### Expected behavior

Be present with the actual requested page instead of an http/500 one.

### Additional context

The E-Mail sent out to the admin contains more details: https://gist.github.com/e1mo/3ff19a204e3f9342818dd92de0fb8c28

This seems to be related to the `js18n` of django. Looking in `${pkgs.pretix}/lib/python3.*/site-packages/pretix/static.dist/jsi18n/` the requested `de-informal/` is missing.

### Notify maintainers

@mweinelt 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[e1mo@hyperion:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.39, NixOS, 24.05 (Uakari), 24.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/zaza7mgggz4m5h6z18kajabf4wciaj47-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297708
