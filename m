From: "saipavanc" <saipavanc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to connect to gpclient on nixos unstable
Date: Sun, 08 Dec 2024 19:24:26 +0000
Message-ID: <363340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363340
X-GitHub-Login: saipavanc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I am trying to connect to globalprotect vpn, but I am unable to do so.

## Steps To Reproduce

Steps to reproduce the behavior:
```
sudo  gpclient --fix-openssl connect <portal>
[2024-12-08T19:17:51Z INFO  gpclient::cli] gpclient started: 2.3.9 (2024-11-20)
[2024-12-08T19:17:51Z INFO  gpapi::portal::prelogin] Portal prelogin with user_agent: PAN GlobalProtect
[2024-12-08T19:17:51Z INFO  gpapi::portal::prelogin] Perform prelogin, user_agent: PAN GlobalProtect
[2024-12-08T19:17:51Z INFO  gpauth::cli] gpauth started: 2.3.9 (2024-11-20)
[2024-12-08T19:17:51Z INFO  gpauth::cli] Fixing OpenSSL environment
[2024-12-08T19:17:51Z INFO  gpauth::auth_window] Open auth window, user_agent: PAN GlobalProtect

** (gpauth:7778): WARNING **: 13:17:51.347: webkit_settings_set_enable_offline_web_application_cache is deprecated and does nothing.
[2024-12-08T19:17:51Z INFO  gpauth::auth_window] Auth window user agent: Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.0 Safari/605.1.15
[2024-12-08T19:17:51Z INFO  gpauth::auth_window] Load the SAML request as URI...

(process:7799): dconf-WARNING **: 13:17:51.614: Unable to open /root/.nix-profile/share/dconf/profile/user: Permission denied
[2024-12-08T19:17:52Z INFO  gpauth::auth_window] Loaded uri: https://p**********u/nusso/XUI/?realm=%2F**********n&goto=h**********n#login/
[2024-12-08T19:17:52Z INFO  gpauth::auth_window] Trying to read auth data from response headers...
[2024-12-08T19:17:52Z INFO  gpauth::auth_window] No saml-auth-status header found
[2024-12-08T19:17:52Z INFO  gpauth::auth_window] No auth data found in headers, trying to read from body...
[2024-12-08T19:17:52Z INFO  gpauth::auth_window] Failed to read auth data from body: No auth data found
[2024-12-08T19:17:52Z INFO  gpauth::auth_window] No auth data found, it may not be the /SAML20/SP/ACS endpoint
[2024-12-08T19:17:52Z INFO  gpauth::auth_window] Raise window in 1 second(s)
[2024-12-08T19:17:54Z INFO  gpapi::utils::window] Window not raised: Failed to raise window: GlobalProtect Login
[2024-12-08T19:17:57Z INFO  gpauth::auth_window] Loaded uri: https://p**********u/nusso/oauth2/authorize?state=W**********c&nonce=r**********m&response_mode=f**********t&redirect_uri=h**********2&response_type=i**********n&scope=o**********d&client_id=n**********b&agent_provider=t**********e&agent_realm=%2F**********n
[2024-12-08T19:17:57Z INFO  gpauth::auth_window] Trying to read auth data from response headers...
[2024-12-08T19:17:57Z INFO  gpauth::auth_window] No saml-auth-status header found
[2024-12-08T19:17:57Z INFO  gpauth::auth_window] No auth data found in headers, trying to read from body...
[2024-12-08T19:17:57Z INFO  gpauth::auth_window] Failed to read auth data from body: No auth data found
[2024-12-08T19:17:57Z INFO  gpauth::auth_window] No auth data found, it may not be the /SAML20/SP/ACS endpoint
[2024-12-08T19:17:58Z INFO  gpauth::auth_window] Loaded uri: https://a**********m/frame/frameless/v4/auth?sid=f**********1&tx=e**********w&req-trace-group=a**********5
[2024-12-08T19:17:58Z INFO  gpauth::auth_window] Trying to read auth data from response headers...
[2024-12-08T19:17:58Z INFO  gpauth::auth_window] No saml-auth-status header found
[2024-12-08T19:17:58Z INFO  gpauth::auth_window] No auth data found in headers, trying to read from body...
[2024-12-08T19:17:59Z INFO  gpauth::auth_window] Failed to read auth data from body: No auth data found
[2024-12-08T19:17:59Z INFO  gpauth::auth_window] No auth data found, it may not be the /SAML20/SP/ACS endpoint
[2024-12-08T19:17:59Z INFO  gpauth::auth_window] Loaded uri: https://a**********m/frame/v4/preauth/healthcheck?sid=f**********1
[2024-12-08T19:17:59Z INFO  gpauth::auth_window] Trying to read auth data from response headers...
[2024-12-08T19:17:59Z INFO  gpauth::auth_window] No saml-auth-status header found
[2024-12-08T19:17:59Z INFO  gpauth::auth_window] No auth data found in headers, trying to read from body...
[2024-12-08T19:17:59Z INFO  gpauth::auth_window] Failed to read auth data from body: No auth data found
[2024-12-08T19:17:59Z INFO  gpauth::auth_window] No auth data found, it may not be the /SAML20/SP/ACS endpoint
[2024-12-08T19:18:00Z WARN  gpauth::auth_window] Failed to load uri: https://a**********m/frame/v4/return?sid=f**********1 with error: Load request cancelled
[2024-12-08T19:18:00Z INFO  gpauth::auth_window] Loaded uri: https://a**********m/frame/v4/return?sid=f**********1
[2024-12-08T19:18:00Z INFO  gpauth::auth_window] No response found in main resource
[2024-12-08T19:18:00Z INFO  gpauth::auth_window] Got invalid auth data, retrying...
[2024-12-08T19:18:00Z INFO  gpapi::portal::prelogin] Portal prelogin with user_agent: PAN GlobalProtect
[2024-12-08T19:18:00Z INFO  gpauth::auth_window] Injected loading element successfully
[2024-12-08T19:18:00Z INFO  gpapi::portal::prelogin] Perform prelogin, user_agent: PAN GlobalProtect
[2024-12-08T19:18:00Z INFO  gpauth::auth_window] Load the SAML request as URI...
[2024-12-08T19:18:00Z WARN  gpauth::auth_window] Failed to load uri: https://a**********m/frame/frameless/v4/auth?sid=f**********1&tx=e**********w with error: Load request cancelled
[2024-12-08T19:18:00Z INFO  gpauth::auth_window] Loaded uri: https://a**********m/frame/frameless/v4/auth?sid=f**********1&tx=e**********w
[2024-12-08T19:18:00Z INFO  gpauth::auth_window] No response found in main resource
[2024-12-08T19:18:00Z INFO  gpauth::auth_window] Got invalid auth data, retrying...
[2024-12-08T19:18:00Z INFO  gpapi::portal::prelogin] Portal prelogin with user_agent: PAN GlobalProtect
[2024-12-08T19:18:00Z INFO  gpauth::auth_window] Injected loading element successfully
[2024-12-08T19:18:00Z INFO  gpapi::portal::prelogin] Perform prelogin, user_agent: PAN GlobalProtect
[2024-12-08T19:18:00Z INFO  gpauth::auth_window] Load the SAML request as URI...
[2024-12-08T19:18:00Z WARN  gpauth::auth_window] Failed to load uri: https://f**********u/idp/profile/SAML2/Redirect/SSO?execution=e**********1&_eventId_proceed=1 with error: Load request cancelled
[2024-12-08T19:18:00Z INFO  gpauth::auth_window] Loaded uri: https://f**********u/idp/profile/SAML2/Redirect/SSO?execution=e**********1&_eventId_proceed=1
[2024-12-08T19:18:00Z INFO  gpauth::auth_window] No response found in main resource
[2024-12-08T19:18:00Z INFO  gpauth::auth_window] Got invalid auth data, retrying...
[2024-12-08T19:18:00Z INFO  gpapi::portal::prelogin] Portal prelogin with user_agent: PAN GlobalProtect
[2024-12-08T19:18:00Z INFO  gpapi::portal::prelogin] Perform prelogin, user_agent: PAN GlobalProtect
[2024-12-08T19:18:00Z INFO  gpauth::auth_window] Injected loading element successfully
[2024-12-08T19:18:00Z INFO  gpauth::auth_window] Load the SAML request as URI...
[2024-12-08T19:18:00Z WARN  gpauth::auth_window] Failed to load uri: https://f**********u/idp/profile/SAML2/Redirect/SSO?SAMLRequest=l**********%3D&RelayState=%2F**********x with error: Load request cancelled
[2024-12-08T19:18:00Z INFO  gpauth::auth_window] Loaded uri: https://f**********u/idp/profile/SAML2/Redirect/SSO?SAMLRequest=l**********%3D&RelayState=%2F**********x
[2024-12-08T19:18:00Z INFO  gpauth::auth_window] No response found in main resource
[2024-12-08T19:18:00Z INFO  gpauth::auth_window] Got invalid auth data, retrying...
[2024-12-08T19:18:00Z INFO  gpapi::portal::prelogin] Portal prelogin with user_agent: PAN GlobalProtect
[2024-12-08T19:18:00Z INFO  gpauth::auth_window] Injected loading element successfully
[2024-12-08T19:18:00Z INFO  gpapi::portal::prelogin] Perform prelogin, user_agent: PAN GlobalProtect
[2024-12-08T19:18:00Z INFO  gpauth::auth_window] Load the SAML request as URI...
[2024-12-08T19:18:00Z WARN  gpauth::auth_window] Failed to load uri: https://f**********u/idp/profile/SAML2/Redirect/SSO?SAMLRequest=l**********%3D&RelayState=%2F**********x with error: Load request cancelled
[2024-12-08T19:18:00Z INFO  gpauth::auth_window] Loaded uri: https://f**********u/idp/profile/SAML2/Redirect/SSO?SAMLRequest=l**********%3D&RelayState=%2F**********x
[2024-12-08T19:18:00Z INFO  gpauth::auth_window] No response found in main resource
[2024-12-08T19:18:00Z INFO  gpauth::auth_window] Got invalid auth data, retrying...
[2024-12-08T19:18:00Z INFO  gpapi::portal::prelogin] Portal prelogin with user_agent: PAN GlobalProtect
[2024-12-08T19:18:00Z INFO  gpapi::portal::prelogin] Perform prelogin, user_agent: PAN GlobalProtect
[2024-12-08T19:18:00Z INFO  gpauth::auth_window] Injected loading element successfully
[2024-12-08T19:18:00Z INFO  gpauth::auth_window] Load the SAML request as URI...
[2024-12-08T19:18:00Z WARN  gpauth::auth_window] Failed to load uri: https://f**********u/idp/profile/SAML2/Redirect/SSO?SAMLRequest=l**********%3D&RelayState=A**********x with error: Load request cancelled
[2024-12-08T19:18:00Z INFO  gpauth::auth_window] Loaded uri: https://f**********u/idp/profile/SAML2/Redirect/SSO?SAMLRequest=l**********%3D&RelayState=A**********x
[2024-12-08T19:18:00Z INFO  gpauth::auth_window] No response found in main resource
[2024-12-08T19:18:00Z INFO  gpauth::auth_window] Got invalid auth data, retrying...
[2024-12-08T19:18:00Z INFO  gpapi::portal::prelogin] Portal prelogin with user_agent: PAN GlobalProtect
[2024-12-08T19:18:01Z INFO  gpauth::auth_window] Injected loading element successfully
[2024-12-08T19:18:01Z INFO  gpapi::portal::prelogin] Perform prelogin, user_agent: PAN GlobalProtect
[2024-12-08T19:18:01Z INFO  gpauth::auth_window] Load the SAML request as URI...
[2024-12-08T19:18:01Z WARN  gpauth::auth_window] Failed to load uri: https://f**********u/idp/profile/SAML2/Redirect/SSO?SAMLRequest=l**********%3D&RelayState=A**********x with error: Load request cancelled
[2024-12-08T19:18:01Z INFO  gpauth::auth_window] Loaded uri: https://f**********u/idp/profile/SAML2/Redirect/SSO?SAMLRequest=l**********%3D&RelayState=A**********x
[2024-12-08T19:18:01Z INFO  gpauth::auth_window] No response found in main resource
[2024-12-08T19:18:01Z INFO  gpauth::auth_window] Got invalid auth data, retrying...
[2024-12-08T19:18:01Z INFO  gpapi::portal::prelogin] Portal prelogin with user_agent: PAN GlobalProtect
[2024-12-08T19:18:01Z INFO  gpapi::portal::prelogin] Perform prelogin, user_agent: PAN GlobalProtect
[2024-12-08T19:18:01Z INFO  gpauth::auth_window] Injected loading element successfully
[2024-12-08T19:18:01Z INFO  gpauth::auth_window] Load the SAML request as URI...
[2024-12-08T19:18:01Z WARN  gpauth::auth_window] Failed to load uri: https://f**********u/idp/profile/SAML2/Redirect/SSO?SAMLRequest=l**********P&RelayState=A**********x with error: Load request cancelled
[2024-12-08T19:18:01Z INFO  gpauth::auth_window] Loaded uri: https://f**********u/idp/profile/SAML2/Redirect/SSO?SAMLRequest=l**********P&RelayState=A**********x
[2024-12-08T19:18:01Z INFO  gpauth::auth_window] No response found in main resource
[2024-12-08T19:18:01Z INFO  gpauth::auth_window] Got invalid auth data, retrying...
[2024-12-08T19:18:01Z INFO  gpapi::portal::prelogin] Portal prelogin with user_agent: PAN GlobalProtect
[2024-12-08T19:18:01Z INFO  gpauth::auth_window] Injected loading element successfully
[2024-12-08T19:18:01Z INFO  gpapi::portal::prelogin] Perform prelogin, user_agent: PAN GlobalProtect
[2024-12-08T19:18:01Z INFO  gpclient::connect] Failed to connect portal with prelogin: Auth cancelled
```
## Expected behavior
Will connect to the vpn

## Additional context

It opens a small window for the SAML two factor authentication, but then displays a message "Got invalid token... retrying". I have always used globalprotect vpn client on arch and never had any issues. So, there is no problem with the vpn server.
## Metadata

## Notify maintainers

@Binary-Eater @m1dugh

---
GitHub: https://github.com/NixOS/nixpkgs/issues/363340
