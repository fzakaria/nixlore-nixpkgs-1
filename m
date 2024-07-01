From: "Thatoo" <Thatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] betterbird: 115.9.0 -> 115.12.0
Date: Mon, 01 Jul 2024 09:07:01 +0000
Message-ID: <323760.c2199625524@nixpkgs.nixlore.dev>
In-Reply-To: <323760@nixpkgs.nixlore.dev>
References: <323760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323760#issuecomment-2199625524
X-GitHub-Login: Thatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far, it doesnt build. I get the following error :
```
building the system configuration...
error: builder for '/nix/store/dc24nivvwj1i94bafwkij5kwnf0h80bl-betterbird-unwrapped-115.12.0.drv' failed with exit code 1;
       last 10 log lines:
       >     let currentEOY = Services.prefs.getIntPref("app.donation.eoy.version", 1);
       >     Services.prefs.setIntPref("app.donation.eoy.version.viewed", currentEOY);
       >   },
       > };
       >
       > /**
       >
       > error: patch failed: mail/base/content/messenger.js:445
       > error: mail/base/content/messenger.js: patch does not apply
       > /nix/store/wlyv97ijb3dhisnb9s9lv3s0dj905mkl-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/dc24nivvwj1i94bafwkij5kwnf0h80bl-betterbird-unwrapped-115.12.0.drv'.
```
```
$ sudo nix log /nix/store/dc24nivvwj1i94bafwkij5kwnf0h80bl-betterbird-unwrapped-115.12.0.drv

error: while searching for:
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/dc24nivvwj1i94bafwkij5kwnf0h80bl-betterbird-unwrapped-115.12.0.drv^*'
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
.........................................
...
...
...
// Donation appeal.
pref("app.donation.eoy.version", 5);
pref("app.donation.eoy.version.viewed", 0);
pref("app.donation.eoy.url", "https://www.thunderbird.net/thunderbird/115.0/spring24/");

// IMAP-JS disabled, Bug 1707547.
pref("mailnews.imap.jsmodule", false);


error: patch failed: mail/app/profile/all-thunderbird.js:1405
error: mail/app/profile/all-thunderbird.js: patch does not apply
Checking patch mail/base/content/messenger.js...
error: while searching for:
   *
   * @returns {boolean} - True if the donation appeal page should be opened.
   */
  shouldShowEOYDonationAppeal() {
    let currentEOY = Services.prefs.getIntPref("app.donation.eoy.version", 1);
    let viewedEOY = Services.prefs.getIntPref(
      "app.donation.eoy.version.viewed",
      0
    );

    // True if the user never saw the donation appeal, this is not a new
    // profile (since users are already prompted to donate after downloading),
    // and we're not running tests.
    return (
      viewedEOY < currentEOY &&
      !specialTabs.shouldShowPolicyNotification() &&
      !Cu.isInAutomation
    );
  },

  /**
   * Open the end of year appeal in a new web browser page. We don't open this
   * in a tab due to the complexity of the donation site, and we don't want to
   * handle that inside Thunderbird.
   */
  showEOYDonationAppeal() {
    let url = Services.prefs.getStringPref("app.donation.eoy.url");
    let protocolSvc = Cc[
      "@mozilla.org/uriloader/external-protocol-service;1"
    ].getService(Ci.nsIExternalProtocolService);
    protocolSvc.loadURI(Services.io.newURI(url));

    let currentEOY = Services.prefs.getIntPref("app.donation.eoy.version", 1);
    Services.prefs.setIntPref("app.donation.eoy.version.viewed", currentEOY);
  },
};

/**

error: patch failed: mail/base/content/messenger.js:445
error: mail/base/content/messenger.js: patch does not apply
/nix/store/wlyv97ijb3dhisnb9s9lv3s0dj905mkl-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
```
