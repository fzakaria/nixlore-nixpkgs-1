From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] concord: 2.3.0 -> 2.4.0
Date: Sun, 27 Apr 2025 18:56:29 +0000
Message-ID: <401279.c2833593667@nixpkgs.nixlore.dev>
In-Reply-To: <401279@nixpkgs.nixlore.dev>
References: <401279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401279#issuecomment-2833593667
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin build failures seem to be regressions. Error is:

```
Undefined symbols for architecture x86_64:
  "_curl_easy_cleanup", referenced from:
      _ua_cleanup in user-agent.o
      __cws_cleanup in curl-websocket.o
  "_curl_easy_getinfo", referenced from:
      _discord_requestor_info_read in discord-rest_request.o
      _ua_info_extract in user-agent.o
      __ws_curl_tls_check in websockets.o
      _cws_send in curl-websocket.o
      _cws_ping in curl-websocket.o
      _cws_pong in curl-websocket.o
      _cws_close in curl-websocket.o
      ...
  "_curl_easy_init", referenced from:
      _ua_conn_start in user-agent.o
      _cws_new in curl-websocket.o
  "_curl_easy_pause", referenced from:
      __cws_send in curl-websocket.o
  "_curl_easy_perform", referenced from:
      _ua_conn_easy_perform in user-agent.o
      _ua_easy_run in user-agent.o
  "_curl_easy_setopt", referenced from:
      __discord_request_send in discord-rest_request.o
      _ua_conn_start in user-agent.o
      _ua_conn_setup in user-agent.o
      _ws_start in websockets.o
      _cws_close in curl-websocket.o
      _cws_new in curl-websocket.o
  "_curl_easy_strerror", referenced from:
      _discord_requestor_info_read in discord-rest_request.o
      __discord_request_to_multipart in discord-rest_request.o
      _ua_conn_setup in user-agent.o
      _ua_conn_easy_perform in user-agent.o
      _ua_easy_run in user-agent.o
      _ws_end in websockets.o
  "_curl_escape", referenced from:
      _discord_create_reaction in channel.o
      _discord_delete_own_reaction in channel.o
      _discord_delete_user_reaction in channel.o
      _discord_get_reactions in channel.o
      _discord_delete_all_reactions_for_emoji in channel.o
      _discord_search_guild_members in guild.o
  "_curl_free", referenced from:
      _discord_create_reaction in channel.o
      _discord_delete_own_reaction in channel.o
      _discord_delete_user_reaction in channel.o
      _discord_get_reactions in channel.o
      _discord_delete_all_reactions_for_emoji in channel.o
      _discord_search_guild_members in guild.o
      _ua_conn_add_header in user-agent.o
      ...
  "_curl_getdate", referenced from:
      _discord_ratelimiter_build in discord-rest_ratelimit.o
  "_curl_global_cleanup", referenced from:
      _ccord_global_init in concord-once.o
      _ccord_global_cleanup in concord-once.o
  "_curl_global_init", referenced from:
      _ccord_global_init in concord-once.o
  "_curl_mime_addpart", referenced from:
      __discord_request_to_multipart in discord-rest_request.o
  "_curl_mime_data", referenced from:
      __discord_request_to_multipart in discord-rest_request.o
  "_curl_mime_filedata", referenced from:
      __discord_request_to_multipart in discord-rest_request.o
  "_curl_mime_filename", referenced from:
      __discord_request_to_multipart in discord-rest_request.o
  "_curl_mime_free", referenced from:
      _ua_conn_stop in user-agent.o
      _ua_easy_run in user-agent.o
  "_curl_mime_init", referenced from:
      _ua_conn_setup in user-agent.o
  "_curl_mime_name", referenced from:
      __discord_request_to_multipart in discord-rest_request.o
  "_curl_mime_type", referenced from:
      __discord_request_to_multipart in discord-rest_request.o
  "_curl_multi_add_handle", referenced from:
      __discord_request_send in discord-rest_request.o
      _ws_start in websockets.o
  "_curl_multi_cleanup", referenced from:
      _discord_requestor_cleanup in discord-rest_request.o
      _discord_gateway_cleanup in discord-gateway.o
  "_curl_multi_info_read", referenced from:
      _discord_requestor_info_read in discord-rest_request.o
      _ws_end in websockets.o
  "_curl_multi_init", referenced from:
      _discord_requestor_init in discord-rest_request.o
      _discord_gateway_init in discord-gateway.o
  "_curl_multi_perform", referenced from:
      _ws_easy_run in websockets.o
  "_curl_multi_remove_handle", referenced from:
      _discord_requestor_info_read in discord-rest_request.o
      _ws_end in websockets.o
  "_curl_multi_setopt", referenced from:
      _io_poller_curlm_add in io_poller.o
      _io_poller_curlm_del in io_poller.o
  "_curl_multi_socket_all", referenced from:
      _discord_requestor_info_read in discord-rest_request.o
      _io_poller_perform in io_poller.o
      _ws_multi_socket_run in websockets.o
  "_curl_multi_strerror", referenced from:
      _ws_easy_run in websockets.o
      _ws_multi_socket_run in websockets.o
  "_curl_multi_wait", referenced from:
      _ws_easy_run in websockets.o
  "_curl_slist_append", referenced from:
      _ua_conn_add_header in user-agent.o
      _cws_new in curl-websocket.o
      _cws_add_header in curl-websocket.o
  "_curl_slist_free_all", referenced from:
      _ua_cleanup in user-agent.o
      __cws_cleanup in curl-websocket.o
  "_curl_version_info", referenced from:
      _cws_new in curl-websocket.o
ld: symbol(s) not found for architecture x86_64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
```
