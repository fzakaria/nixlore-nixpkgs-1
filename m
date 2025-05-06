From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanidm: fix provisioning patches for 1.4.x -> 1.5.x
Date: Tue, 06 May 2025 19:08:00 +0000
Message-ID: <404722.patch.a9777b458bf2@nixpkgs.nixlore.dev>
In-Reply-To: <404722@nixpkgs.nixlore.dev>
References: <404722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404722/commits/a9777b458bf2c6fd22e830a41766d89162fc0c43
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See:
- https://github.com/oddlama/kanidm-provision/issues/25
- https://github.com/oddlama/kanidm-provision/issues/14#issuecomment-2762144679

Co-authored-by: Benjamin Bädorf <hello@benjaminbaedorf.eu>
(cherry picked from commit b27ab91a6bd821383c3ad4eee3415cc5a2c7047d)
---
 .../1_5/oauth2-basic-secret-modify.patch      | 179 ++++--------------
 1 file changed, 35 insertions(+), 144 deletions(-)

diff --git a/pkgs/by-name/ka/kanidm/patches/1_5/oauth2-basic-secret-modify.patch b/pkgs/by-name/ka/kanidm/patches/1_5/oauth2-basic-secret-modify.patch
index 80bd4c16bd9b..f064d0cb4586 100644
--- a/pkgs/by-name/ka/kanidm/patches/1_5/oauth2-basic-secret-modify.patch
+++ b/pkgs/by-name/ka/kanidm/patches/1_5/oauth2-basic-secret-modify.patch
@@ -1,27 +1,20 @@
-From e9dfca73e6fb80faf6fc106e7aee6b93c0908525 Mon Sep 17 00:00:00 2001
-From: oddlama <oddlama@oddlama.org>
-Date: Fri, 1 Nov 2024 12:26:17 +0100
+From cf50a972b446b0ae051cfa4b01d82a4f8077386e Mon Sep 17 00:00:00 2001
+From: Benjamin Bädorf <hello@benjaminbaedorf.eu>
+Date: Fri, 28 Mar 2025 19:27:42 +0100
 Subject: [PATCH 1/2] oauth2 basic secret modify
 
 ---
  server/core/src/actors/v1_write.rs | 42 ++++++++++++++++++++++++++++++
  server/core/src/https/v1.rs        |  6 ++++-
  server/core/src/https/v1_oauth2.rs | 29 +++++++++++++++++++++
- server/lib/src/constants/acp.rs    |  6 +++++
- 4 files changed, 82 insertions(+), 1 deletion(-)
+ server/lib/src/constants/acp.rs    |  8 ++++++
+ 4 files changed, 84 insertions(+), 1 deletion(-)
 
 diff --git a/server/core/src/actors/v1_write.rs b/server/core/src/actors/v1_write.rs
-index 732e826c8..0fe66503f 100644
+index 732e826c8..a2b8e503f 100644
 --- a/server/core/src/actors/v1_write.rs
 +++ b/server/core/src/actors/v1_write.rs
-@@ -317,20 +317,62 @@ impl QueryServerWriteV1 {
-         };
- 
-         trace!(?del, "Begin delete event");
- 
-         idms_prox_write
-             .qs_write
-             .delete(&del)
+@@ -324,6 +324,48 @@ impl QueryServerWriteV1 {
              .and_then(|_| idms_prox_write.commit().map(|_| ()))
      }
  
@@ -70,21 +63,11 @@ index 732e826c8..0fe66503f 100644
      #[instrument(
          level = "info",
          skip_all,
-         fields(uuid = ?eventid)
-     )]
-     pub async fn handle_reviverecycled(
-         &self,
-         client_auth_info: ClientAuthInfo,
-         filter: Filter<FilterInvalid>,
-         eventid: Uuid,
 diff --git a/server/core/src/https/v1.rs b/server/core/src/https/v1.rs
 index c410a4b5d..cc67cac6c 100644
 --- a/server/core/src/https/v1.rs
 +++ b/server/core/src/https/v1.rs
-@@ -1,17 +1,17 @@
- //! The V1 API things!
- 
- use axum::extract::{Path, State};
+@@ -4,7 +4,7 @@ use axum::extract::{Path, State};
  use axum::http::{HeaderMap, HeaderValue};
  use axum::middleware::from_fn;
  use axum::response::{IntoResponse, Response};
@@ -93,21 +76,7 @@ index c410a4b5d..cc67cac6c 100644
  use axum::{Extension, Json, Router};
  use axum_extra::extract::cookie::{Cookie, CookieJar, SameSite};
  use compact_jwt::{Jwk, Jws, JwsSigner};
- use kanidm_proto::constants::uri::V1_AUTH_VALID;
- use std::net::IpAddr;
- use uuid::Uuid;
- 
- use kanidm_proto::internal::{
-     ApiToken, AppLink, CUIntentToken, CURequest, CUSessionToken, CUStatus, CreateRequest,
-     CredentialStatus, DeleteRequest, IdentifyUserRequest, IdentifyUserResponse, ModifyRequest,
-@@ -3120,20 +3120,24 @@ pub(crate) fn route_setup(state: ServerState) -> Router<ServerState> {
-         )
-         .route(
-             "/v1/oauth2/:rs_name/_image",
-             post(super::v1_oauth2::oauth2_id_image_post)
-                 .delete(super::v1_oauth2::oauth2_id_image_delete),
-         )
-         .route(
+@@ -3127,6 +3127,10 @@ pub(crate) fn route_setup(state: ServerState) -> Router<ServerState> {
              "/v1/oauth2/:rs_name/_basic_secret",
              get(super::v1_oauth2::oauth2_id_get_basic_secret),
          )
@@ -118,25 +87,11 @@ index c410a4b5d..cc67cac6c 100644
          .route(
              "/v1/oauth2/:rs_name/_scopemap/:group",
              post(super::v1_oauth2::oauth2_id_scopemap_post)
-                 .delete(super::v1_oauth2::oauth2_id_scopemap_delete),
-         )
-         .route(
-             "/v1/oauth2/:rs_name/_sup_scopemap/:group",
-             post(super::v1_oauth2::oauth2_id_sup_scopemap_post)
-                 .delete(super::v1_oauth2::oauth2_id_sup_scopemap_delete),
-         )
 diff --git a/server/core/src/https/v1_oauth2.rs b/server/core/src/https/v1_oauth2.rs
-index d3966a7ad..f89c02c69 100644
+index f399539bc..ffad9921e 100644
 --- a/server/core/src/https/v1_oauth2.rs
 +++ b/server/core/src/https/v1_oauth2.rs
-@@ -144,20 +144,49 @@ pub(crate) async fn oauth2_id_get_basic_secret(
- ) -> Result<Json<Option<String>>, WebError> {
-     let filter = oauth2_id(&rs_name);
-     state
-         .qe_r_ref
-         .handle_oauth2_basic_secret_read(client_auth_info, filter, kopid.eventid)
-         .await
-         .map(Json::from)
+@@ -151,6 +151,35 @@ pub(crate) async fn oauth2_id_get_basic_secret(
          .map_err(WebError::from)
  }
  
@@ -172,25 +127,19 @@ index d3966a7ad..f89c02c69 100644
  #[utoipa::path(
      patch,
      path = "/v1/oauth2/{rs_name}",
-     request_body=ProtoEntry,
-     responses(
-         DefaultApiResponse,
-     ),
-     security(("token_jwt" = [])),
-     tag = "v1/oauth2",
-     operation_id = "oauth2_id_patch"
 diff --git a/server/lib/src/constants/acp.rs b/server/lib/src/constants/acp.rs
-index be1836345..ebf4445be 100644
+index 7c0487745..3cd83ad52 100644
 --- a/server/lib/src/constants/acp.rs
 +++ b/server/lib/src/constants/acp.rs
-@@ -658,36 +658,38 @@ lazy_static! {
-             Attribute::Image,
-         ],
-         modify_present_attrs: vec![
-             Attribute::Description,
-             Attribute::DisplayName,
-             Attribute::OAuth2RsName,
-             Attribute::OAuth2RsOrigin,
+@@ -665,6 +665,7 @@ lazy_static! {
+             Attribute::OAuth2RsOriginLanding,
+             Attribute::OAuth2RsSupScopeMap,
+             Attribute::OAuth2RsScopeMap,
++            Attribute::OAuth2RsBasicSecret,
+             Attribute::OAuth2AllowInsecureClientDisablePkce,
+             Attribute::OAuth2JwtLegacyCryptoEnable,
+             Attribute::OAuth2PreferShortUsername,
+@@ -681,6 +682,7 @@ lazy_static! {
              Attribute::OAuth2RsOriginLanding,
              Attribute::OAuth2RsSupScopeMap,
              Attribute::OAuth2RsScopeMap,
@@ -198,16 +147,7 @@ index be1836345..ebf4445be 100644
              Attribute::OAuth2AllowInsecureClientDisablePkce,
              Attribute::OAuth2JwtLegacyCryptoEnable,
              Attribute::OAuth2PreferShortUsername,
-             Attribute::OAuth2AllowLocalhostRedirect,
-             Attribute::OAuth2RsClaimMap,
-             Attribute::Image,
-         ],
-         create_attrs: vec![
-             Attribute::Class,
-             Attribute::Description,
-             Attribute::DisplayName,
-             Attribute::OAuth2RsName,
-             Attribute::OAuth2RsOrigin,
+@@ -766,6 +768,7 @@ lazy_static! {
              Attribute::OAuth2RsOriginLanding,
              Attribute::OAuth2RsSupScopeMap,
              Attribute::OAuth2RsScopeMap,
@@ -215,21 +155,7 @@ index be1836345..ebf4445be 100644
              Attribute::OAuth2AllowInsecureClientDisablePkce,
              Attribute::OAuth2JwtLegacyCryptoEnable,
              Attribute::OAuth2PreferShortUsername,
-             Attribute::OAuth2AllowLocalhostRedirect,
-             Attribute::OAuth2RsClaimMap,
-             Attribute::Image,
-         ],
-         create_classes: vec![
-             EntryClass::Object,
-             EntryClass::OAuth2ResourceServer,
-@@ -759,37 +761,39 @@ lazy_static! {
-             Attribute::Image,
-         ],
-         modify_present_attrs: vec![
-             Attribute::Description,
-             Attribute::DisplayName,
-             Attribute::Name,
-             Attribute::OAuth2RsOrigin,
+@@ -783,6 +786,7 @@ lazy_static! {
              Attribute::OAuth2RsOriginLanding,
              Attribute::OAuth2RsSupScopeMap,
              Attribute::OAuth2RsScopeMap,
@@ -237,17 +163,7 @@ index be1836345..ebf4445be 100644
              Attribute::OAuth2AllowInsecureClientDisablePkce,
              Attribute::OAuth2JwtLegacyCryptoEnable,
              Attribute::OAuth2PreferShortUsername,
-             Attribute::OAuth2AllowLocalhostRedirect,
-             Attribute::OAuth2RsClaimMap,
-             Attribute::Image,
-         ],
-         create_attrs: vec![
-             Attribute::Class,
-             Attribute::Description,
-             Attribute::Name,
-             Attribute::DisplayName,
-             Attribute::OAuth2RsName,
-             Attribute::OAuth2RsOrigin,
+@@ -871,6 +875,7 @@ lazy_static! {
              Attribute::OAuth2RsOriginLanding,
              Attribute::OAuth2RsSupScopeMap,
              Attribute::OAuth2RsScopeMap,
@@ -255,21 +171,7 @@ index be1836345..ebf4445be 100644
              Attribute::OAuth2AllowInsecureClientDisablePkce,
              Attribute::OAuth2JwtLegacyCryptoEnable,
              Attribute::OAuth2PreferShortUsername,
-             Attribute::OAuth2AllowLocalhostRedirect,
-             Attribute::OAuth2RsClaimMap,
-             Attribute::Image,
-         ],
-         create_classes: vec![
-             EntryClass::Object,
-             EntryClass::Account,
-@@ -864,38 +868,40 @@ lazy_static! {
-             Attribute::OAuth2StrictRedirectUri,
-         ],
-         modify_present_attrs: vec![
-             Attribute::Description,
-             Attribute::DisplayName,
-             Attribute::Name,
-             Attribute::OAuth2RsOrigin,
+@@ -889,6 +894,7 @@ lazy_static! {
              Attribute::OAuth2RsOriginLanding,
              Attribute::OAuth2RsSupScopeMap,
              Attribute::OAuth2RsScopeMap,
@@ -277,18 +179,15 @@ index be1836345..ebf4445be 100644
              Attribute::OAuth2AllowInsecureClientDisablePkce,
              Attribute::OAuth2JwtLegacyCryptoEnable,
              Attribute::OAuth2PreferShortUsername,
-             Attribute::OAuth2AllowLocalhostRedirect,
-             Attribute::OAuth2RsClaimMap,
-             Attribute::Image,
-             Attribute::OAuth2StrictRedirectUri,
-         ],
-         create_attrs: vec![
-             Attribute::Class,
-             Attribute::Description,
-             Attribute::Name,
-             Attribute::DisplayName,
-             Attribute::OAuth2RsName,
-             Attribute::OAuth2RsOrigin,
+@@ -980,6 +986,7 @@ lazy_static! {
+             Attribute::OAuth2RsOriginLanding,
+             Attribute::OAuth2RsSupScopeMap,
+             Attribute::OAuth2RsScopeMap,
++            Attribute::OAuth2RsBasicSecret,
+             Attribute::OAuth2AllowInsecureClientDisablePkce,
+             Attribute::OAuth2JwtLegacyCryptoEnable,
+             Attribute::OAuth2PreferShortUsername,
+@@ -999,6 +1006,7 @@ lazy_static! {
              Attribute::OAuth2RsOriginLanding,
              Attribute::OAuth2RsSupScopeMap,
              Attribute::OAuth2RsScopeMap,
@@ -296,13 +195,5 @@ index be1836345..ebf4445be 100644
              Attribute::OAuth2AllowInsecureClientDisablePkce,
              Attribute::OAuth2JwtLegacyCryptoEnable,
              Attribute::OAuth2PreferShortUsername,
-             Attribute::OAuth2AllowLocalhostRedirect,
-             Attribute::OAuth2RsClaimMap,
-             Attribute::Image,
-             Attribute::OAuth2StrictRedirectUri,
-         ],
-         create_classes: vec![
-             EntryClass::Object,
 -- 
-2.46.1
-
+2.47.2
